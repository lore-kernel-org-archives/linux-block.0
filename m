Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917278;
	b=CUxhkYVg6ho28e812Sa9INsTTosxREPRVABdx6thokv2e8Ny+62y7HXDxiikxVmMC3Pl
	 OsWN0me4mmK8Kmxl92y4Cpngo4xNSigfKRAUfIMk9j3VXgMsyhpMdXJdZ3mYY1PE11pDa
	 EiKKVy3+4iG3bfPj/3pZKR4RBs+i8EH6OugjL0xQZsOY1+aXgrJ69wbrfbsHjHyAF3bwW
	 OfiQZAKbYrOKaUPNZUCJD62NW2WaCnvxKqmm5ch+2cEl/0SlX9IPomQgksBXUZVvA+1lK
	 rb945j0e14KcsfD8poPyfYlTreaMkoVqMIF/tQW4hWKSiVQ5/cwE97lBCBErXWEFD3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917278;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=dHLPabQuk08MVma7BlXSIQupOJAstNdBwuNRHKHgY4E=;
	b=T0DI2x6S0AHpRozfBTYwSJNllr1yeLyk3l0ogvS5qc0Wli6195HPIkmtshkFTbdsIDpV
	 E1f4pJKPn7+ec8suHwEEWoGUruo01HKkRI6d/slBNG0gcnxkfzq/mkvWiV2pgvE85hZSG
	 2ycutN1oSx6ersLIDG+9FDMrMV8+kDJ4PixCH49skD4Bbi/MFSrXkVZqM7EwLqOt1qV4w
	 t4u615jmyFxeX0lP32wMBZeVpd9rz0ctt8U7tizrTQ8XMYU75xZqbBBxzSWQK7c+z1O61
	 WSmRz5Pr6MARDa3nAk8glNVqQT6AgCPQSAao5yDCEpTjbBZQlWcJqngO0BVAU8bPhcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=SeJevRMF;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFA6F606A689
	for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 15:41:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFA6F606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=SeJevRMF
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-389b2887035so932151eec.1
        for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 07:41:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796917277; x=1797522077; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dHLPabQuk08MVma7BlXSIQupOJAstNdBwuNRHKHgY4E=;
        b=SeJevRMFJov1s6dvpb5s6e9K++WwzU2WSig4jrmTabBkFQrJUpvkeiQC4RFH8wqKFC
         VQxj2izGLpSSQkf/zrMbh8Y1zz2o0he7c98qCFfoTJ5dnFwH15rd6vgkpkEc1JZIZUny
         fAZxliqfSDxfhRsZ0/jpD5QEw8R4eLNTNM0ADJLX7rL0x8r8d4u3C/cvtVsSFKlNW71U
         G6LbXKR3GoWOPWmaXm9itNOuGmow3uVpinVX9ZIfWsRLKd12zzLFn/8pUjkvg2WTJQuA
         wqJc17Ji/EbT/2iPu6tRGeLBflf43K5ZVMtmR3kokq8+pzPq8QBB0xHFzZbNpgM6OU20
         KcZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796917277; x=1797522077;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dHLPabQuk08MVma7BlXSIQupOJAstNdBwuNRHKHgY4E=;
        b=UuaNJirioTc5RbwpTtLkvrkYnfhzFj6C3hJcIkH45tHDYgHzvOk4w1H3VODgUqIA7v
         Nx+cGQZ76zBZdURMU9LbIFH9qhf4tAfYsrnm2t7mD1BLk0+CDbzrpQFqYnRWBudBzMee
         D8y5aleo8FxogMPEbvPcy+88HV8eqioUnqj+ek1Js2eCInwZSWdQ7hnWLo0i4beFb9e8
         ikGAze763F3sMv8tvZyvOWuIvwxkddTbl619kksP2Wx0D0tro0vsIf+3kH72zuNs92m2
         YPGbXMTaOr49D2VpPqNaACy0kr4/edILYpRlaBUAyzdGab2CbIobl5tv5Z2Qw7ZigASa
         nkpg==
X-Forwarded-Encrypted: i=1; AL+hErF0ImuP78LI2LRLZMgiJVu3C/pIh+4QSx3tK6eO9isupAJs7CyvN9yjxz+4LJxlP5N0OYyIgiB1UzSbeg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFLPTGLBbJbQwCdfLChDEWWqM1kzBRqidj8Md/b0QgTezG/n2HG
	WtLPS5AKIkjxVTtSBR8e+WYbxYHLUeI4CHCHxbs9gdmS9dmVfpTg4GLk1SuIDdrK5Xg=
X-Gm-Gg: AZFdTZctHdWk2Z2R621Aw3mW5AmJgZNzAD21VyDa56HBRxKpqnTioSH/jEAZEh9R+bv
	jGI05zwZgJgG2hvOqJm9trgfg1Gf7gaATcp6fR+zG+evqvxkBUjZZSNOhV+uo97gjSDVg3/ZchQ
	DYPbW6q5Q0qJ+KvRwIDI5xmW+wXO1479xm5GAfSqziL2TzCI9RJWYxl2YwjSoo5oE5NTO6nh+xQ
	X0s25B9c+K2n6vuyEl2m3kxl/iQK9ngo2V7JGy9XEhjFDD5Cs673oT/GNCf3aJlS2yMgMjXalY3
	smQrzTqxeWx1S5E5MNB5IDHg7qWvG6Lhp4PxkDuvKbI6bcmXtO6kZrdWzTi7Yv2TkFZ5pH9vffs
	J1c2SijA1UUblQTMj9O2cN+fVF9Mnby8jxjut6DHTSmkHLPRs5IJqv+gMAC/dB9+abHBWTwi6dN
	7lwFp67I6sryMvkeRviXoo01YJ41l414KyPC1Rr8zpj3gzScyogc1oAREkpZqPH0EGtEn5bxEjk
	tbzAS2WeiINboGHUTAAS0ywBKz57xepYrviUWulmjEcKBB53VZHes2U+3A64N/yAUBrqY5rjN1v
	tOy8jcDXR+TltTQbU+eVJmZHvhiIosnFX0t+vUOLp/Z5oMDgyRPOVxqRogHt0fwv5LMsrRD065G
	xSAn2AREsmAI5Xfiu80QOlBwjxHzZwB6l+ww7naBrr0/2ydQv
X-Received: by 2002:a05:7301:f81:b0:387:4ed9:405f with SMTP id 5a478bee46e88-389bc59e477mr5732513eec.24.1796917276876;
        Thu, 10 Dec 2026 07:41:16 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm40756459eec.3.2026.12.10.07.41.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:41:16 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: "Michael S. Tsirkin" <mst@redhat.com>, 
 Jason Wang <jasowangio@gmail.com>, 
 Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>, 
 Stefan Hajnoczi <stefanha@redhat.com>, 
 =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
 Xuan Zhuo <xuanzhuo@linux.alibaba.com>, virtualization@lists.linux.dev, 
 linux-block@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261210103241.94739-1-yanhaishuang@cmss.chinamobile.com>
References: <20261210103241.94739-1-yanhaishuang@cmss.chinamobile.com>
Subject: Re: [PATCH] virtio_blk: restore the cache mode after a device
 reset
Message-Id: <179691727596.31811.15291118812720341325.b4-ty@b4>
Date: Thu, 10 Dec 2026 08:41:15 -0700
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


On Thu, 10 Dec 2026 02:32:39 -0800, Haishuang Yan wrote:
> Writing to cache_type changes the wce config field of the device. The
> reset on suspend or PCI function reset reverts it, but the queue limits
> keep the mode the user set. After "write through" is set on a device that
> defaults to writeback, the device is back in writeback mode on resume
> while the block layer still sends no flushes, so fsync() returns success
> for data that may only be in the host cache.
> 
> [...]

Applied, thanks!

[1/1] virtio_blk: restore the cache mode after a device reset
      commit: fe225321b902907bc112577b33b0defd255844f2

Best regards,
-- 
Jens Axboe



