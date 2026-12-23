Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798000810;
	b=sDawcUpdFr+tGSKEUGRuwjsRB2dwDTt+7XsmK1xHKY2r1aKycJKGoSffytey5jzHohFB
	 REXX2YNlubtfIdtHglKYitzBR+vBmIjC3IZrwijaCWxqROuI5WvLvJIoszBa6MjwmK/XT
	 7TgCRZHAsXauyRkEtWDCILHHfBqoroKQ9lo9BFbxVyaD4igmk7oGefrYoVWMrwQX+n6rR
	 tKgoRfDbGXFHM8M6WKSBK0AVEf0dCMvanjziZYx/KHNr8Jpr3EvK5KqH3JgRqfImKunSJ
	 J9noiLatZ7yliwm02YdyzO3k84Law0XYfVDOhXeMGBPc6ln0U1cAT2zUie5noJdJwsg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798000810;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=neIPiQFuqbiu1ngsSBgt8tM+ZzQGhmawS+9ZocVFNdQ=;
	b=j53mHblCM45tyUsV9AHyItywgeuYcmR8jnsOG3Ji1iL/LlZiQa5M1OXgKEGgpXQq8zku
	 nqB/GuVUG6pH+xcYN+pWZc3kBOIDAR5/c6ymtMZTUIe94ag4cpwYxJQY+c41kt1XP1aMn
	 Ba4X8GkVSBWGLcSRUGGJfxV2xiHQpN4SrwfTVgcqgUubejLtYp1u1SbbcCbg4HnQn7Eox
	 uEzBsTL5i7qm6cj66QzD2I62C9tGf6xuCIzznE9KffYVlFiEHazO+x9/JqtdfMCitY90G
	 96BgdZRE4TKOZEz9FULsX4xtLzw0luOm5p3ZeM87rqNLrHInXl83b3Z/rTLHsRVWgoQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=laveeshbansal.com;
	spf=pass smtp.mailfrom=laveeshbansal.com;
	dkim=pass header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=jm60QTCy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com [165.173.182.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF4A2606A31A;
	Wed, 23 Dec 2026 04:40:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF4A2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=jm60QTCy
ARC-Seal: i=1; a=rsa-sha256; t=1798000806; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=KOcFOqW8NH+hj0DATazo9+6bKvl7dcnY+y7+Ri4Kc9v9QjRIQOgZeeXSymWyy8Qsai8N23Kin8SzoSEn1sqdFE2Y30c/TDgVC6tcbbp/40pcASpc2zLog3rSK0Ly5r+FOGNfT9bOHxY2E95gXTGlgjKEd5P0MiSG1erPbICZBMw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798000806; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=neIPiQFuqbiu1ngsSBgt8tM+ZzQGhmawS+9ZocVFNdQ=; 
	b=j10HWvBjITD8H6T/5fC6LaSr9odc6mPU+aJ5PELnjxANLFnif0fRuQNw6StI82eThFG2tSdqa0WPXH4bsXVftMjJ7wNz0nX6fJDRLmZ5eD1IbZU1U500QNpnjKDgf6fK9TSKg9ei+YfNzGiuLc/kp5GNVD2MZZuerhL/7b3R5Ps=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=laveeshbansal.com;
	spf=pass  smtp.mailfrom=laveeshb@laveeshbansal.com;
	dmarc=pass header.from=<laveeshb@laveeshbansal.com>
DKIM-Signature: a=rsa-sha256; b=jm60QTCyy1YdpFkuEPhvRjsEdChzLcD/uOIwEB7cV/l/U+zLs7DeyCcxoA9PtQbWbXcMtxGqWF1NuOrHSJdj5sPcRH0I2i0ortfZAUV2qaLwhNee8Zpl52D23qL4a5ll4Fe+FIz/KkHdUw8ZMt5VgzmbEARlmb8i+PmAEbIF5tQ=; c=relaxed/relaxed; s=zoho; d=laveeshbansal.com; v=1; bh=neIPiQFuqbiu1ngsSBgt8tM+ZzQGhmawS+9ZocVFNdQ=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798000803803637.3726599185617;
	Tue, 22 Dec 2026 20:40:03 -0800 (PST)
From: Laveesh Bansal <laveeshb@laveeshbansal.com>
To: Eric Biggers <ebiggers@kernel.org>
Cc: linux-crypto@vger.kernel.org,
	linux-block@vger.kernel.org
Subject: Re: blk-crypto-fallback: use the AES-XTS library
Date: Tue, 22 Dec 2026 20:39:56 -0800
Message-ID: <20261223043956.50558-1-laveeshb@laveeshbansal.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261215191736.GA3183571@google.com>
References: <20261215150315.17138-1-laveeshb@laveeshbansal.com> <20261215191736.GA3183571@google.com>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-ZohoMailClient: External

On Tue, Dec 15, 2026 at 07:17:36PM +0000, Eric Biggers wrote:
> It has to wait until the rest of the architecture-optimized AES-XTS code is
> migrated into the library.

Hi Eric

I can take on migrating the arm64 AES-XTS code into the library if you
haven't already started on it.

Thanks
Laveesh
