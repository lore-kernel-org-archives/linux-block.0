Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002610;
	b=EpDp6ErCPK6f3PH843ApYyhN6g3afc6ODWSqRhwz5yeeC1K69025jfjVidVA3EGlQAC6
	 zuXL/OQaI7XcJCOPd6zDgI87ZYoct8VyA8W835lzLtN9YFAPS5uDuZIgMgI0GmyWRJiT+
	 SzopM2E9vnDCIkKPDvYYlI/2cF2aDEtFUd7IYu4/8I8NQp62rXJRWTpgMrixK948McDSY
	 YQ6CYIvAGl66/MjpRqACFyfzUFU6rOusTOehwtOST30oC4BGaCo7Tj3O/3oFf5FUzYFh9
	 NxkvvAW3uryA10tObfC/ZLTk89orm05o1HE4lKH4441JMhLTswqDZlakg6OgdIfG/tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002610;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=PWNQJmhiv7PS7gNWsmokOFnbMWVOqnLR4qgM/zioXIg=;
	b=kpYq5cj4UUV3Ojv4JWzz2INreYmtJZI5uTNI88djo0/06CQJ+BDzpC7ch18q5opzubXf
	 kod8XZk9rQH3f99eLqH22H4i07qS8ijIV5aa5k2m5zdf6y4Q0N7qfVwgQEQa2SVPLBor9
	 Rh9KjiQjCH2cJUB3+axvvWy794cmpPT1pRpeHO0IpvcXdwCa3fB2Fy2vUYbkXdXS4SrKR
	 LCBeFLYk4FHjNcldKjynfeLzWFaBOLUECnpTb+DcpVHjcSDcT/siBpyE6R39n/u8DsMYr
	 l3xvT7yUg2tQIzesJpodwit3BsNaj+nxAemQK7pcbbgDqnIWdkV4uwF6ReRIY/OXf+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b7MKkINl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3031606A325
	for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 15:23:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b7MKkINl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7E861F01564;
	Fri, 11 Dec 2026 15:23:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797002609;
	bh=PWNQJmhiv7PS7gNWsmokOFnbMWVOqnLR4qgM/zioXIg=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=b7MKkINlCA10h8OFswTjC1d2sNHq00NaaTiSTEk2+6GGIRvHNuFVWxIz9xk70ufiJ
	 hCQCdaQBAQPpoKrmM+9hfsuGMKx3aWi8pdfYbUUTsh2UMnHwnqEqhNHbRtNzQD9a4F
	 5Smig4r8taZ7dnrD3PU+Mgw0BiD2aqJTjfJ54okGFfrARbtig7QiibMOtkZWg13Sof
	 2bxDO18g06Z9oFgBOqLdnFhF/RZHPWn26gPs91Xu0+L2XiIBd+AM+BQhQeGL4C1Q8+
	 t0OoJ3+Oui9b5ePOnXD94+ioOacnZHrUmcu6jEXQuCiqBWN7mMynOSIn4cQniYcAcj
	 59+ah0bYcd3jA==
From: Christian Brauner <brauner@kernel.org>
To: linux-block@vger.kernel.org, Gleb Chesnokov <gleb.chesnokov@scst.dev>
Cc: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <b520c362-c26f-4796-847e-b982383582b0@scst.dev>
References: <b520c362-c26f-4796-847e-b982383582b0@scst.dev>
Subject: Re: [PATCH] block: drop the claim on a rejected write open by path
Message-Id: <20261211-probieren-spalten-holztisch-7e548de23fa1@brauner>
Date: Fri, 11 Dec 2026 16:23:26 +0100
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev-79e7b

On Thu, 26 Nov 2026 13:27:00 +0300, Gleb Chesnokov wrote:
> bdev_file_open_by_path() checks whether the device is read-only after
> bdev_file_open_by_dev() has already claimed it for the caller's holder.
> On this error path, fput() can defer ->release() until after the caller
> gets -EACCES. A different holder can still get -EBUSY, and the block
> layer can still call ->mark_dead() after the caller has freed its holder
> state. The caller receives no file with which to release the claim.
> 
> [...]

Applied to the vfs.fixes branch of the vfs/vfs.git tree.
Patches in the vfs.fixes branch should appear in linux-next soon.

Please report any outstanding bugs that were missed during review in a
new review to the original patch series allowing us to drop it.

It's encouraged to provide Acked-bys and Reviewed-bys even though the
patch has now been applied. If possible patch trailers will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. If in doubt, please check the listed branch.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git
branch: vfs.fixes

[1/1] block: drop the claim on a rejected write open by path
      https://git.kernel.org/vfs/vfs/c/0ca54c94c5b1

