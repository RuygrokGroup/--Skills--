const REPOSITORY_ISSUES_URL = 'https://github.com/ruygrok-group/skills/issues/new';

const FEEDBACK_ROUTES = Object.freeze({
  problem: `${REPOSITORY_ISSUES_URL}?template=install-problem.yml`,
  feedback: `${REPOSITORY_ISSUES_URL}?template=quick-feedback.yml`,
  feature: `${REPOSITORY_ISSUES_URL}?template=feature-request.yml`,
});

function getFeedbackPayload() {
  return {
    schemaVersion: 'ecc.feedback.v1',
    privacy: 'public-github',
    diagnosticsUploaded: false,
    routes: { ...FEEDBACK_ROUTES },
  };
}

function problemReportLines() {
  return [
    'Report this problem (GitHub issue):',
    FEEDBACK_ROUTES.problem,
    'Ruygrok Group does not upload diagnostics. Redact paths, repository names, prompts, and secrets before sharing output.',
  ];
}

function exitFeedbackLines() {
  return [
    'Exit feedback (public GitHub issue):',
    FEEDBACK_ROUTES.feedback,
    'Ruygrok Group does not upload diagnostics or block uninstall.',
  ];
}

module.exports = {
  FEEDBACK_ROUTES,
  exitFeedbackLines,
  getFeedbackPayload,
  problemReportLines,
};
