Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795908404;
	b=GYSfRvOn3bXqIM8L9x+TTs9/FthbqKVcKU2/3vioNvIbStRNGhKC4weUzeSZb4RJgTN7
	 dZlZt8Xk0MYGZnDYK+OuSSpzVNzluGX+UTHpusEYrMVDxkWuJNwpMdBEhH0QxRjLxNxEu
	 /kqFNAkjNe8mCs4EguJRRezWWw8fMkeWG63cTBDPafZD/pzOD84Qw+REktcUyoc8mt+Zg
	 7IDqqdrHgiPirVSz5dbqVsvNZAn2qa9XveTpGhDtqIKH+we9y9t8A4X3YrLDztysyUsal
	 IJ6mxdSFe0pUkS+1rc5mYym6GdP4v2ifsx1omxaF/9xf0TJ3a93J0n039DMH7lLaUOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795908404;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Content-Language:To:Cc:From:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=1pGH1qZ2UbCJos3EJh+VHwOXSgg4avSkvYfzLXV/OrQ=;
	b=h9XR6mDdBD0N043WUy0OVC8PXoWty7xfU2LZ1TV65EMP5/06Lf91fMYwXQGTI/rBtWHJ
	 4B/8XKU8XaONAI1jTVOK2GLEmlBZ7y55qZaifBtvWvoCXuVB7HO8iDn22OvDNSmmfoVi7
	 BhGav8i15Ei+ltzOunSNuLUnh/sUiK+cW7nqnYG7m468BopOZolbum6O/+jro3tAoA4z7
	 5mFTllnIkL7eivDPuiUev+HmH4vPciXUOP4h7zyIFLHTHJJQN6NFmSQKdDgztvHsMSqQa
	 VRn+ZwiYsNro6hcx9d9nFzVZRzag5X/E0XiLTCRMDOm6HUz1B7V18fC9F9eOAzuae1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=a7Bnsn4A;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEFB0606A31C
	for <linux-block@vger.kernel.org>; Sat, 28 Nov 2026 23:26:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEFB0606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=a7Bnsn4A
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-385d8a00598so15150351eec.1
        for <linux-block@vger.kernel.org>; Sat, 28 Nov 2026 15:26:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1795908401; x=1796513201; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1pGH1qZ2UbCJos3EJh+VHwOXSgg4avSkvYfzLXV/OrQ=;
        b=a7Bnsn4AqpQAd3gRuvdOq421JxpL1QNUUKejmheIHbFJ+KW2OxViwKxAKxkhnlcscm
         Xxwv+Kw+VUTFJhMHJoiki2yQjCzwwcH9WD7xgbgU2/bpcBfPicqR80ToKiLQIRc8BhVH
         Ha4nS5lUF5LIVhzwsKuS891OWpXCcFY24XRidgd8taGRahikFUmy6umRUpin0Tpqmqcu
         GdvvkVarFfI4CQHJGiucgXVCwgCDgx9cKijN6fVK7vq7M4J55mbaY2F7ZG7lOxTJNobR
         fE2C+2q+pQLhVtm+EFmpGAaxqBYQIaILXroF02BBL/pQBJfGnReGD5NmvDKfGRga0bl7
         DfnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795908401; x=1796513201;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1pGH1qZ2UbCJos3EJh+VHwOXSgg4avSkvYfzLXV/OrQ=;
        b=zprZ61y+BsLbEmjlodYXaJaa+8JoWUso9n+tpA0fOOrlKCMfM4lgF8vWE/GCeyJ9di
         UxMFV+zrzabl4dv3vJ8yzjSTZg71fgGumkH1Bs7LoYTG+O+YV3auAzjNBbeLQ8zBOHUO
         /RLi25HJg5fnjVlJN5LmC68sq2g7NOZHkdD4MFp/OJm41gagd4uq3BjbWEBU8UMUgdQn
         9GX/4Uw169UGn45ugZfroQRaBVE96fKB1I6Np8vilGJcstWy8nNcpJVdRtZAU6ghD4mR
         LO8JUe31eoVqhohMoIV8DMRfDLh+nd8Lofj9E2M6hzdT9EKrPWf2jZf6XfG+F/+B6/9q
         SP/Q==
X-Gm-Message-State: APuU4Z8LP0MIbn4FSoUdPXHXd/KGXx4vSD2U+ZDu8VfRLrpfb0EGopac
	nDbUdOT6QjcoPlSeBQ4hTsXXfOT1I4hcb7WP0vQml4CNZR/UfZMaDz6PxTh7dq8VKSd//poO825
	jcFRt854=
X-Gm-Gg: AZFdTZcy6JJKqMdyOK7NzjayjysCv0qk+Qa0Q21UptCALAPsZgZRPcPi8Ap77qNVToB
	Ea2Vk8rNzbpJKi4zR+bkRreeriueJdaaX88GIfUUEg4KlfGtOxxymNJen7RoAEH2Hqh2BI2kHcb
	scAp5iI3uz6+HTBDC+x5UuokXSnhRCCC+Znz4ClGloBkFJqGjr0cKp1k/+YQG0pMl8KetUo/dCK
	Cd2Uyi5jB6leuYDKcw2lgmlbJ8gKWxNoJvVOQXufTDVSgVuFRbFFqzVBdH1hoxlBZz04lkRklqk
	k1EsHrdhSxmS8PzpckHCUuzL2LVBhC3AhDC+fBBORYu9W/BmR+m2TjrjOiCJ8yZH11Ad+nkLw+e
	fyID8VwRoQurN2FjzrgyKE5bNIX66jsw+RxXRILQPpsSD2v1u/s82yyexZCLBUZHAtghgFGSmA3
	gOMuUnkdtZy/ze0KaRe5NFei124DpvTxuFq/0MEGTmJ7AJIcAETnW0TECswvVA0BQR9+AgTQAux
	QJlY3MbVEoVtEP7iu/3aWWFd6TMSgQiUlxERNLu58s8exdGyqjCoe/VPCk6RwsxO16L6+/FMZCx
	VYMzODe3baBJ+z3lw2ZmXiOTOp1668Jw7TY2kfDbuTqYB+E50w8AKTwxpyJqa4Tb6jqWxL9zKYN
	/WzeCKN5sw0wncf1lM199uSBAMHRkqwr1FlLtUSWmthD6nTgc
X-Received: by 2002:a05:7300:7316:b0:386:c5d3:7300 with SMTP id 5a478bee46e88-386c5d37603mr20493834eec.12.1795908401469;
        Sat, 28 Nov 2026 15:26:41 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e99fdsm101051131eec.5.2026.11.28.15.26.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 28 Nov 2026 15:26:40 -0800 (PST)
Message-ID: <5a6a58ee-f07e-40ae-8601-0f4aa9a6f4fe@kernel.dk>
Date: Sat, 28 Nov 2026 16:26:40 -0700
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: "linux-block@vger.kernel.org" <linux-block@vger.kernel.org>
From: Jens Axboe <axboe@kernel.dk>
Subject: [GIT PULL] block fixes for 7.4-rc5
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Linus,

Here are the block fixes for this week. Just a fix fixes this time
around, which is nice. This pull request contains:

- Fix discard splitting for non-power-of-two granularities, as dm-thin
  otherwise never saw a complete block and left the mapping allocated.

- Reject a zero-length BLKSECDISCARD range, which otherwise invalidated
  the entire page cache of the device.

- Bounce user PI buffers for writes when the integrity profile remaps
  reference tags, as the remap otherwise wrote to pages the caller only
  mapped for reading.

- ublk selftests build fix

Please pull!


The following changes since commit 5a29cfaf51105039d156dd8a61d2783e8b653667:

  Documentation: block: document error injection delay feature (2026-11-18 09:06:32 -0700)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux tags/block-7.4-20261127

for you to fetch changes up to 348d25516523c3edfec477d56abde2b2491dbf9d:

  block: bounce user PI when writes may remap reference tags (2026-11-27 20:15:27 -0700)

----------------------------------------------------------------
block-7.4-20261127

----------------------------------------------------------------
Hungyu Lin (1):
      block: fix discard alignment for non-power-of-two granularities

Sasha Levin (1):
      selftests/ublk: use the configured kernel UAPI headers

Zakaria Belkadi (1):
      block: bounce user PI when writes may remap reference tags

Zizhi Wo (1):
      block: fix BLKSECDISCARD zero-length range causing page cache invalidation

 block/bio-integrity.c                 |  5 +++++
 block/blk-lib.c                       | 28 +++++++++++++--------------
 block/ioctl.c                         | 13 +++++--------
 tools/testing/selftests/ublk/Makefile |  3 ++-
 4 files changed, 26 insertions(+), 23 deletions(-)

-- 
Jens Axboe

