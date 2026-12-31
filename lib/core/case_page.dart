/// Address of a project's standalone page. Pure Dart, so the site and
/// tool/build_case_pages.dart agree on every slug.
String caseSlug(String projectName) => projectName
    .toLowerCase()
    .replaceAll(RegExp(r'[^a-z0-9]+'), '-')
    .replaceAll(RegExp(r'^-|-$'), '');

String casePagePath(String projectName) => 'work/${caseSlug(projectName)}/';
