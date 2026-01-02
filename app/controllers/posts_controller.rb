class PostsController < ApplicationController
  before_action :set_post, only: %i[ show edit update destroy ]

  # GET /posts or /posts.json
  def index
    @posts = Post.all
  end

  # GET /posts/1 or /posts/1.json
  def show
  end

  # GET /posts/new
  def new
    @post = Post.new
  end

  # GET /posts/1/edit
  def edit
  end

  # POST /posts or /posts.json
  def create
    @post = Post.new(post_params)
    save_post(:new)
  end

  # PATCH/PUT /posts/1 or /posts/1.json
  def update
    @post.assign_attributes(post_params)
    save_post(:edit)
  end

  # DELETE /posts/1 or /posts/1.json
  def destroy
    @post.destroy!

    redirect_to posts_path, notice: "Post was successfully destroyed.", status: :see_other
  end

  private
  # Use callbacks to share common setup or constraints between actions.
  def set_post
    @post = Post.find(params.expect(:id))
  end

  # Only allow a list of trusted parameters through.
  def post_params
    params.expect(post: [ :title, :body ])
  end

  def save_post(template)
    if params[:publish]
      publish_post(template)
    else
      save_draft
    end
  end

  def publish_post(template)
    if @post.publish
      redirect_to @post, notice: "Post published"
    else
      render template, status: :unprocessable_entity
    end
  end

  def save_draft
    @post.save
    redirect_to @post, notice: "Draft saved"
  end
end
