const express = require('express');
const router = express.Router();
const JoiningDocumentController = require('../controllers/joiningDocument.controller');
const {
  uploadJoiningDocuments,
  persistJoiningDocuments,
  authorizeJoiningUser,
  authorizeJoiningDocument,
  authorizeExpiryJoiningDocument,
  authorizeJoiningDocumentCron,
} = require('../middleware/joiningDocumentSecurity');

router.post(
  '/v1/addJoiningDocument',
  uploadJoiningDocuments,
  authorizeJoiningUser,
  persistJoiningDocuments,
  JoiningDocumentController.addJoiningDocument
);

router.get(
  '/v1/getJoiningDocumentByUserMasterID',
  authorizeJoiningUser,
  JoiningDocumentController.getJoiningDocumentByUserMasterID
);
router.post(
  '/v1/deleteJoiningDocument',
  authorizeJoiningDocument,
  JoiningDocumentController.deleteJoiningDocument
);
router.get(
  '/v1/getJoiningDocumnetByID',
  authorizeJoiningDocument,
  JoiningDocumentController.getJoiningDocumnetByID
);

router.post(
  '/v1/editJoiningDocument',
  uploadJoiningDocuments,
  authorizeJoiningDocument,
  persistJoiningDocuments,
  JoiningDocumentController.editJoiningDocument
);

router.post(
  '/v1/renewJoiningDocument',
  uploadJoiningDocuments,
  authorizeJoiningDocument,
  persistJoiningDocuments,
  JoiningDocumentController.renewJoiningDocument
);

router.get(
  '/v1/getJoiningDocumnetHistroyByID',
  authorizeJoiningUser,
  JoiningDocumentController.getJoiningDocumnetHistoryByID
);

router.post(
  '/v1/expiryJoiningDocument',
  authorizeExpiryJoiningDocument,
  JoiningDocumentController.expiryJoiningDocument
);

router.get(
  '/v1/expiryJoiningDocumentCron',
  authorizeJoiningDocumentCron,
  JoiningDocumentController.expiryJoiningCron
);

module.exports = router;
