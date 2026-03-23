# Contributing to JT Calendar

Thank you for considering contributing! Here's how you can help.

## Getting Started

1. Fork the repository
2. Clone your fork: `git clone https://github.com/YOUR_USERNAME/jt_calendar.git`
3. Create a branch: `git checkout -b feature/my-feature`
4. Install dependencies: `flutter pub get`

## Development

```bash
# Format code
dart format .

# Run analysis
flutter analyze

# Run tests
flutter test

# Run tests with coverage
flutter test --coverage
```

## Pull Request Guidelines

- Follow [Conventional Commits](https://www.conventionalcommits.org/) for commit messages
- Ensure `flutter analyze` passes with zero warnings
- Ensure `dart format .` produces no changes
- Add tests for new features
- Update documentation for public API changes
- Keep PRs focused — one feature/fix per PR

## Code Style

- Use `const` constructors wherever possible
- Annotate all types explicitly (no `dynamic`)
- Document all public APIs with Dartdoc
- Keep files under 300 lines
- Keep functions under 50 lines

## Reporting Issues

Use the [issue templates](https://github.com/artik0din/jt_calendar/issues/new/choose) for bug reports and feature requests.

## License

By contributing, you agree that your contributions will be licensed under the MIT License.
