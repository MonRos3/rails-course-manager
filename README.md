[![Review Assignment Due Date](https://classroom.github.com/assets/deadline-readme-button-22041afd0340ce965d47ae6ef1cefeee28c7c493a6346c4f15d667ab976d596c.svg)](https://classroom.github.com/a/G6DNoecE)

# README.md

## Student Information

Your name: Monica Ball

Your student ID: 900759903

Class and section: CS 3701-001

## Assignment Details

Assignment number: 06: Final Assessment

Setup Information: this assignment uses podman and React.

## How to run:

1 - Clone the repository:

```bash
git clone https://github.com/msu-denver-cs/cs3710-fall-2025-001-assignment-06-MonRos3.git
```

2 - cd into `cs3710-fall-2025-001-assignment-06-MonRos3`.

3 - enter `podman machine start` into the terminal.

4 - start rails container in podman. Enter the following into the terminal:

```bash
podman run -it -p 3000:3000 -v ${PWD}:/home drsjb80/rails-dev
```

5 - the terminal prompt should change, indicating you are in the container. Enter the following into terminal to install dependencies:

```bash
bundle install
```

6 - set up the database:

```bash
rails db:migrate
rails db:seed
```

7 - build Tailwind CSS:

```bash
rails tailwindcss:build
```

8 - start the rails server by entering the following into terminal:

```bash
rails server -b 0.0.0.0
```

9 - navigate to [http://localhost:3000](http://localhost:3000) to view the React app.

## Extra Credit Considerations

I used tailwindcss to improve how the app looks, configured routes for a default index page, as well as added a navigation bar enhancing the UI/UX.
