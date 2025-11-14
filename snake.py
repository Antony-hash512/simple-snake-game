import pygame
import random

# --- Globals ---
# Colors
BLACK = (0, 0, 0)
WHITE = (255, 255, 255)
GREEN = (0, 255, 0)
RED = (255, 0, 0)

# Screen dimensions
SCREEN_WIDTH = 800
SCREEN_HEIGHT = 600


# --- Classes ---
class Snake:
    """This class represents the snake."""

    def __init__(self):
        self.segments = []
        self.change_x = 20
        self.change_y = 0
        self.score = 0
        for i in range(15):
            x = 250 - (20 * i)
            y = 30
            segment = pygame.Rect(x, y, 19, 19)
            self.segments.append(segment)

    def go_left(self):
        self.change_x = -20
        self.change_y = 0

    def go_right(self):
        self.change_x = 20
        self.change_y = 0

    def go_up(self):
        self.change_x = 0
        self.change_y = -20

    def go_down(self):
        self.change_x = 0
        self.change_y = 20

    def update(self):
        old_segment = self.segments.pop()

        x = self.segments[0].x + self.change_x
        y = self.segments[0].y + self.change_y
        segment = pygame.Rect(x, y, 19, 19)

        self.segments.insert(0, segment)

    def grow(self):
        self.score += 1
        tail = self.segments[-1]
        new_segment = pygame.Rect(tail.x, tail.y, 19, 19)
        self.segments.append(new_segment)

    def draw(self, screen):
        for segment in self.segments:
            pygame.draw.rect(screen, GREEN, segment)


class Food:
    """This class represents the food."""

    def __init__(self):
        self.rect = pygame.Rect(0, 0, 19, 19)
        self.respawn()

    def respawn(self):
        self.rect.x = random.randrange(0, SCREEN_WIDTH - 20, 20)
        self.rect.y = random.randrange(0, SCREEN_HEIGHT - 20, 20)

    def draw(self, screen):
        pygame.draw.rect(screen, RED, self.rect)


# --- Game Logic ---
def main():
    """Main function for the game."""
    pygame.init()

    # Set the height and width of the screen
    size = [SCREEN_WIDTH, SCREEN_HEIGHT]
    screen = pygame.display.set_mode(size)

    pygame.display.set_caption("Snake Game")

    # Create the snake and the food
    snake = Snake()
    food = Food()

    # Loop until the user clicks the close button.
    done = False

    # Used to manage how fast the screen updates
    clock = pygame.time.Clock()

    # -------- Main Program Loop -----------
    while not done:
        for event in pygame.event.get():
            if event.type == pygame.QUIT:
                done = True

            if event.type == pygame.KEYDOWN:
                if event.key == pygame.K_LEFT:
                    snake.go_left()
                if event.key == pygame.K_RIGHT:
                    snake.go_right()
                if event.key == pygame.K_UP:
                    snake.go_up()
                if event.key == pygame.K_DOWN:
                    snake.go_down()

        # --- Game logic should go here
        snake.update()

        # Check if the snake has collided with the food
        if snake.segments[0].colliderect(food.rect):
            food.respawn()
            snake.grow()

        # Check for game over conditions
        # 1. Snake hits the wall
        if (
            snake.segments[0].x < 0
            or snake.segments[0].x > SCREEN_WIDTH - 20
            or snake.segments[0].y < 0
            or snake.segments[0].y > SCREEN_HEIGHT - 20
        ):
            done = True

        # 2. Snake hits itself
        for segment in snake.segments[1:]:
            if snake.segments[0].colliderect(segment):
                done = True

        # --- Screen-clearing code goes here
        screen.fill(BLACK)

        # --- Drawing code should go here
        snake.draw(screen)
        food.draw(screen)

        # Display the score
        font = pygame.font.Font(None, 36)
        text = font.render("Score: " + str(snake.score), True, WHITE)
        screen.blit(text, [10, 10])

        # --- Go ahead and update the screen with what we've drawn.
        pygame.display.flip()

        # --- Limit to 10 frames per second
        clock.tick(10)

    pygame.quit()

    pygame.quit()

if __name__ == "__main__":
    main()
