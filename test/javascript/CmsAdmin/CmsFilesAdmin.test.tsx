import { GraphQLError } from 'graphql';
import * as cmsFilesAdmin from '../../../app/javascript/CmsAdmin/CmsFilesAdmin';
import { CmsFilesAdminQueryDocument } from '../../../app/javascript/CmsAdmin/CmsFilesAdmin/queries.generated';
import { RenameCmsFileDocument } from '../../../app/javascript/CmsAdmin/CmsFilesAdmin/mutations.generated';
import { renderRoute, routeFromModule, userEvent, waitFor } from '../testUtils';

const filesQuery = {
  request: { query: CmsFilesAdminQueryDocument },
  result: {
    data: {
      __typename: 'Query' as const,
      convention: { __typename: 'Convention' as const, id: '1', name: 'Testcon' },
      currentAbility: { __typename: 'Ability' as const, can_create_cms_files: false },
      cmsParent: {
        __typename: 'Convention' as const,
        id: '1',
        cmsFiles: [
          {
            __typename: 'CmsFile' as const,
            id: '2',
            current_ability_can_delete: false,
            file: {
              __typename: 'ActiveStorageAttachment' as const,
              id: '3',
              filename: 'poster.png',
              url: 'https://assets.example.com/poster.png',
              content_type: 'image/png',
              byte_size: 100,
              thumbnailUrl: null,
            },
          },
        ],
      },
    },
  },
};

describe('CmsFilesAdmin', () => {
  it('shows why a rename failed', async () => {
    const user = userEvent.setup();
    const message = "Validation failed for CmsFile: File 'map.png' already exists";
    const { findByRole, getByRole, findByText } = await renderRoute([routeFromModule('/cms_files', cmsFilesAdmin)], {
      initialEntries: ['/cms_files'],
      apolloMocks: [
        filesQuery,
        {
          request: { query: RenameCmsFileDocument, variables: { id: '2', filename: 'map.png' } },
          result: { errors: [new GraphQLError(message)] },
        },
        // the router loads the page again after the action
        filesQuery,
      ],
    });

    await user.click(await findByRole('button', { name: 'Edit' }));
    await user.clear(getByRole('textbox'));
    await user.type(getByRole('textbox'), 'map.png');
    await user.click(getByRole('button', { name: 'Commit changes' }));

    expect(await findByText(message, { exact: false })).toBeInTheDocument();
    await waitFor(() => expect(getByRole('link', { name: 'poster.png' })).toBeInTheDocument());
  });
});
