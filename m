Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797362258;
	b=f89ItQjQnHcIQ/Pjrru/E5JY6uHhN3xVKCfVjwinapQ98MJ9IITjQb7qq/fzD0BSxlLU
	 +y1N+NaGCWKs69pyryQWEbKUjOwg2SV3wxari3SixuFmlvEVLX+NUOIa3zwIbQHZis1Vf
	 qGu63ekQtKp0L1p9DvuKy6UUqQP1nq7CP6YfS0Wcnmge8dB+yD8f/tyz/qyTafMKAnC6o
	 5G2QeCVgAnVqFJ92EucSgkNG+baMXnZ7oZDwTTsv0+yuwnk07GifljUJBY1CKYV0oOyfa
	 z85awSdo+R77afdgW8Rk7zeWlgK8joIJQjU59sTVolMtuJnALhHOXO7O28QlgJGJT7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797362258;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6sK0vflEKZ1JOZong+fySiBt7frhc0P3NURsn9RX8kI=;
	b=ubsHlJHvhuInVvNqXwT8515JPUFxc35dA9DVwHj2Uini/DeB6nGYdDYvm6ey+4nQVivo
	 Jrwc8MIUeVC7HpPGwu57SylKgKLN1x17OKLVl3CVizUbGk9KRnh9xo5t4ff6GXHj1TVif
	 j1fGYBFk+kR85oiEtpc/uDPpjXl5RZoJhjmN2iEpfa0SIXn6ZP7b9WuMRJkiopIR60JbM
	 VjcqI63Dl3UddgCbbqIum19yVUC0rVj1QWeBU+Ni30MS36RS9ZjA7Do74kKARSbclC9IO
	 PQbZ7j+orRsZGVr4fjGLwHmr0LrQCRoeAihMn3X0fuDVTNaqHcohZIABA2cKcEJ4WKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yswi5LHv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C15C606A31D;
	Tue, 15 Dec 2026 19:17:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yswi5LHv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BE071F00936;
	Tue, 15 Dec 2026 19:17:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797362258;
	bh=6sK0vflEKZ1JOZong+fySiBt7frhc0P3NURsn9RX8kI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Yswi5LHvk6T9r7SkVT3mBi35xNHkiVVVnnEOACMkho1YgBfiVueQnVhKyPz6Aso8H
	 Br5eLzyHkp0fnDYOm+ZTv+5+qhWHE0sM+6OIMARUF2ojuui5L8Vy/WMK0wR7iyiGWZ
	 DRmtLDUBwKXKX9O2wDnBYk/QGk2hOLIhOQSk/rUmTeoUyHGySx796zBmfQ9fRg13Ty
	 CfaYEbhn+Otow7dZbWF8NYeVLehzzqYxfwMl7SE/IXAQfL8Qh7oVfhG5TwnTzvBwYV
	 kHk9VBdKSwjZfNX+zOsPfFIVx/y9YLdGFy5/GYQmGgFlppfqpTpsDnNXseNrZ/rI9J
	 VjnDuPNbZC1BQ==
Date: Tue, 15 Dec 2026 19:17:36 +0000
From: Eric Biggers <ebiggers@kernel.org>
To: Laveesh Bansal <laveeshb@laveeshbansal.com>
Cc: linux-crypto@vger.kernel.org, linux-block@vger.kernel.org
Subject: Re: blk-crypto-fallback: use the AES-XTS library
Message-ID: <20261215191736.GA3183571@google.com>
References: <20261215150315.17138-1-laveeshb@laveeshbansal.com>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215150315.17138-1-laveeshb@laveeshbansal.com>

On Tue, Dec 15, 2026 at 07:03:15AM -0800, Laveesh Bansal wrote:
> Hi Eric
> 
> You had mentioned this in the following patch:
> https://lore.kernel.org/all/20260715221153.246410-6-ebiggers@kernel.org/
> 
> > I'm also planning to use this directly in fscrypt and
> > blk-crypto-fallback.
> 
> I wanted to check if you are still planning to work on it.
> If not, I would like to do it.

It has to wait until the rest of the architecture-optimized AES-XTS code
is migrated into the library.

- Eric
