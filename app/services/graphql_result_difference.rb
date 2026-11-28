# frozen_string_literal: true

# Finds where two GraphQL results' data differ.  The order of lists is ignored, because the database doesn't promise one
# for lists that aren't sorted.
module GraphqlResultDifference
  class << self
    # The paths that differ, such as "convention.events[].title".  Empty if there is no difference.
    def paths(data, other_data)
      differences(sorted(data), sorted(other_data), nil).uniq
    end

    private

    def sorted(value)
      case value
      when Hash
        value.sort.to_h.transform_values { |item| sorted(item) }
      when Array
        value.map { |item| sorted(item) }.sort_by(&:to_json)
      else
        value
      end
    end

    def differences(value, other, path)
      return [] if value == other
      return hash_differences(value, other, path) if value.is_a?(Hash) && other.is_a?(Hash)
      return list_differences(value, other, path) if same_length_lists?(value, other)

      [path || "(all data)"]
    end

    def hash_differences(hash, other, path)
      (hash.keys | other.keys).flat_map { |key| differences(hash[key], other[key], [path, key].compact.join(".")) }
    end

    def list_differences(list, other, path)
      list.zip(other).flat_map { |item, other_item| differences(item, other_item, "#{path}[]") }
    end

    def same_length_lists?(value, other)
      value.is_a?(Array) && other.is_a?(Array) && value.size == other.size
    end
  end
end
