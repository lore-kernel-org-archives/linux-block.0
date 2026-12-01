Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796150896;
	b=SaelbjNbfIs38J7TgJQLzCCRT/eJfV3ZKQY3fvQtzV+6EYsqo2v8bnkEq3rzOZrBQRPq
	 2x1VzPhybNa1Vq90sAVU11gxBOelFqeBUgbozLh3R1L09LMSzb8EsiOoDh83u6l9Awxcu
	 TU1Ts/qfJ6JKr8X6cBJc3bfTNlbc5I4TPV0OaqFcYV4sVJCRXAABPNZEtbIX5NDctmQqf
	 vJQNPRyiqbbnlETgzX2UhFE4PduHsBr/22ZMBeN4AumxtPl6+XwN8UIMfGk3dPEUIqVP/
	 mL5haQMHPoAmq1IA/rBFXS+i2DHPd18jHipbFF5HFzPKMLFUyG1rrgXVe5bNHNXOr0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796150896;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=urxjGAIbpMJzkQqtwoIbUXX9szmuZi3Nk0/Q/hdtemo=;
	b=OtMkgCmRQmJcyd+Cki4Jbv81YH3Nm+6S7CI+GGdlRg0xw5XAgiu3V909wiu6R6mZXZkW
	 01urAXQ+G4XtIZ6y4ud7sPprlWNE1skF9txlGEkQCIHFJASYYlBBML5d3Hj+5YPr9fjY2
	 8FpROiORSmpcrekSdM0YdNu/4aZbKua3uD5Ks3vAtBytxQ/cikV5WtZGrpAbf6s35hWa1
	 mq6RshfnFShJAExn8aaB36/nOMWLN03vA35ujC8XPDmetcqdKHWXaqBz4B8b1X2Uhj46k
	 3Vegar3FnF1hhJvYskbplez96w06AC6VQADObafADf86TwojNaxCmop1YBUX1ekx3Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=cBazLIZ7;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 164AD606A31A
	for <linux-block@vger.kernel.org>; Tue,  1 Dec 2026 18:48:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 164AD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=cBazLIZ7
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3863db981d4so16742600eec.0
        for <linux-block@vger.kernel.org>; Tue, 01 Dec 2026 10:48:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796150894; x=1796755694; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=urxjGAIbpMJzkQqtwoIbUXX9szmuZi3Nk0/Q/hdtemo=;
        b=cBazLIZ7vLvfEhsE4wZqB9+5aEfuYTA1Rsx0kjSkI9tefp8BEBxHPPNvQj6pn4dC4x
         fJSIwLopilv32W9Bu5r74rJXdgl1+Q0gynLy62cOZVF3zXt+YlWVciA1S6S+MLOK6kSV
         6owZdW+S8pCLPoUTw7kQbUoZ1/pocwFEz0PHxVj6Hv+d1IVuS0tiNxkn81/GExIDYR5c
         LGnuEz7ZJea0BFvSElVPfhZWR78qFiAQMpYt8pjG5VDsMhoLGuHBM49dGDsU2ucQTv1r
         RF7ygAKn9Ey3y+sUCYlCY7+UxzBoX89bzHs6rgDiQuGV6NtGBY+pz7CRQmzOXoJtFv/A
         pp4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796150894; x=1796755694;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=urxjGAIbpMJzkQqtwoIbUXX9szmuZi3Nk0/Q/hdtemo=;
        b=RatCHNrnrDpohG9udAW+/sB0WPF25CmhClUEGz1u1oeK0OyqTl7UmYm6P7pXZ932Cl
         LnPmtAPqiNYq3z6l2MFleSTX7dCXR/aZe9l6arDFc4tYOtVNscWSmQkzhpBcolRcoA/K
         U7Ld25j/bmzV462t4y4a+4Rqb1oFeSKPQpZCu4L4aP+uHFqiTPUstsmt/Xu1uz7LHdoM
         9YsomrTVwCyQa5kCcz7PDBpWQFJQJ+kjutrIb+feVwiR17gGKC3nR6hszLw01zlewKXX
         ijs9NfAi5hEXJDV5ZX0jULwbmfYuj50rjTb0Ng0TVxZ0bb0BWkwHKWrh064U4Fb/Y7g5
         BYag==
X-Gm-Message-State: APuU4Z9a8ozACgPj03wh6KYoTcCVg1uCtd76WHYLsEIMJSMifk5ufA4c
	cwsss9JRVJasTKsDxDkpd03hCLstQOCWq1SLjirZ3BvlQP8MSjfMG4ZEuHFTK4cSOI8=
X-Gm-Gg: AZFdTZdaC4qhfsgACkX5ifnIgtK9/PrHHGjnSKeAj/IAt+Vv16H3F/zfGJU4QZbrbYf
	oPvzV2a/4mngwQSDrknDP6fsn2FSjQTqDqjDLMTkPFKunUWrpPwv+gV1aXedHdrpgTWIwwcKUrW
	ZOliq4TosMvcxOs89jYAnopSAHPAt4EN9oUjUSEoN8GDpEWcjLEmk9ETGpcgXvjN8km9E1TTpRF
	Ld34Zs1iBXuQ+idMD/ziBwUH65weRlLvBu/e1xZjL1phP+Q9GVpF/ltBFOTeITZN5tKaBnH6VcK
	s/pxmLaAIC9Ii5PZqTzv+sG+r0hl5kISpaduVIyGACJdxXDEHIVLmAmiIG6vDrIBSH4Z6Fd4pX2
	1WGyKZ7/m5VARvMWvoMqN4SIBr1w55AcQ0YZPPCBvZkXbXonyZe59YRlFMh59/lvWHSTY+8Xq4j
	klhjFLtgk+WgdmlDM3XkIs3wXmcgpne+oR/kVl2dDiagnqBI6JNyoslfq3eGqW6MGPxZbDOxoKO
	NXC+hjuL2qx24qBoxYi1/Leule3xoYMJhKk7lRClU0i8KNn6LgT7UYmZONsB6zCe1A5hsjY48Fo
	2A10PWRHCpjwG6a4HfCfAm6R/L+Ggt8Y7/sLePaYR90Iuutw0jaYVxDS8/Ag2lMTZCstSf8m6D1
	Xm1VXB9zFLDRXPheCo3ZgiN0e+3rz6hfHup59XUpCEoqqI4ax
X-Received: by 2002:a05:7300:6da7:b0:36c:3b8a:8090 with SMTP id 5a478bee46e88-3856c9a302amr26444300eec.2.1796150893942;
        Tue, 01 Dec 2026 10:48:13 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm72513818eec.17.2026.12.01.10.48.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 10:48:13 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Bart Van Assche <bvanassche@acm.org>
Cc: linux-block@vger.kernel.org
In-Reply-To: <cover.1796147092.git.bvanassche@acm.org>
References: <cover.1796147092.git.bvanassche@acm.org>
Subject: Re: [PATCH v2 0/3] mtip32xx: fix surprise removal handling
Message-Id: <179615089318.17000.6735562725826430333.b4-ty@b4>
Date: Tue, 01 Dec 2026 11:48:13 -0700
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
X-Mailer: b4 0.15.2


On Tue, 01 Dec 2026 09:56:08 -0800, Bart Van Assche wrote:
> This series fixes an initialization order issue and two surprise removal
> bugs in the mtip32xx driver:
> 
> 1. Initialize port->svc_wait immediately after allocating dd->port in
>    mtip_hw_init(), before requesting the interrupt and enabling
>    HOST_IRQ_EN, so early interrupts cannot wake an uninitialized
>    waitqueue.
> 2. Avoid calling blk_mark_disk_dead() from interrupt context in
>    mtip_check_surprise_removal(). Record the removal with
>    MTIP_DDF_DEAD_BIT, wake the service thread with MTIP_PF_SR_BIT, abort
>    in-flight commands via blk_mq_complete_request(), and mark the disk
>    dead only afterward so holder callbacks acquiring s_umount cannot
>    deadlock waiting on those commands.
> 3. Keep the service thread running across del_gendisk() and abort
>    in-flight commands from mtip_pci_remove() if surprise removal has
>    already occurred, preventing del_gendisk() from hanging indefinitely.
> 
> [...]

Applied, thanks!

[1/3] mtip32xx: initialize svc_wait right after allocating the port
      commit: d1b361cdd61f4857abb5def5dfc1c07b23368bd1
[2/3] mtip32xx: don't mark the disk dead in the irq handler
      commit: 6d1ba6900cae67d3f28ef07384bd1117f4c4ec0d
[3/3] mtip32xx: abort commands in flight on surprise removal
      commit: 56a097bbf6aee4377f831787b115d1cd58672bd2

Best regards,
-- 
Jens Axboe



