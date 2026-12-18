Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602523;
	b=Qp8ttaWTgCJ8MrtyazpEQ9RayAnq8wWSC/NDl1FMiL0BO88nhBO8+EDJn/I937Szxbn5
	 LtzEm1sR3yE2QApIXfKp4G98VcesTx8gSg0QffMLTM+WdgrKNVnhYS86CiRWEIj34AE8I
	 BSBLCBHjc/sUzVyX/GAeX8jLGYVch4fMszrqrnxz2a0aL0arejLZhKWnlehVxARDcdngh
	 Pj4NLQCQ1/F0VJvJtIPcAQ9FiOGuJNjD7V8mjrioymdmwiKXNhuD/Ktx7eqh2P8XtOsiI
	 l6XnOR0NkGPchrDqAFAwGCdfSdKDFsg2gLn2GlhZA18FvPGIqV62U54bzVQU17mn3dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=M6GQMJQJrFRKolLR/3FpKL7/WBZPR37LBfFUzX8gKIg=;
	b=aEgTLb6TtuFxrMlRYrtXKGlDFkUJGPxh5F0sWfrZWiJsxJtCW/fRFKHrzNIO5m67ccay
	 9LPwDkO4wbI5k5f9R7eeXDGppfVDh9spaTBZ9nM5x+gY/HL81TslMkOdks2qaQZyxjUSi
	 ySmoxp0CO3+fTg6rtTXsYrLKH0YFX2QXO0geTDjI1YxQeybO6ud0Upt1ydYF+WQ/cmLrO
	 GkmX4iVqoK8FsetQ4YPTDLn3l/ONh5H4rDsTnPaSrFyLAdpuG1LKRNVRAvk0Q1sDbn4Hd
	 loXY8moa9S9kroFRa/xNsm5Dk+kaI0fUA8MErvPKXbu8MNAS1eDQhZCilzr9i19HvPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=gnNDBpHm;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36879606A331
	for <linux-block@vger.kernel.org>; Fri, 18 Dec 2026 14:02:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36879606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=gnNDBpHm
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38a18d15c4cso3041999eec.1
        for <linux-block@vger.kernel.org>; Fri, 18 Dec 2026 06:02:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797602522; x=1798207322; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M6GQMJQJrFRKolLR/3FpKL7/WBZPR37LBfFUzX8gKIg=;
        b=gnNDBpHmljqmmDUEm5sVC92B3mHVhXtZfr5mFvtOyCbm6Klx7C8WPD/XwsGzrhBqUY
         LSrvbmHyV3CyQXDzgnuHj58Ao5woQfID3rSFb1iKgqvyR3AqRrpvGZ2BGJ6x3/63sdgN
         USoC8XKMQ5rRhbGLB+12nVcVh1QfQbwy/mxAbj5bhtvlCm01q1VUu2Krvwkjm/YrGN63
         zs7ePprQT2fcTJS5iquqUaKYd/IFt9QtnesPA6ZpC7XFFzmDNU/jrAuAnbs6TIFycdJi
         MYg/c+xO25mfmMklBI1O8V1A3PSOrtm5RhqlftmQWW7cDydxX91yO/VlyjZXFa9+ws42
         vEeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602522; x=1798207322;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M6GQMJQJrFRKolLR/3FpKL7/WBZPR37LBfFUzX8gKIg=;
        b=cQ3j/re6BRX01QLyPfk0Vl39189gFFcuCjLgVDN+UxM502yUtjfQiOf6Ki7GVdmryd
         IDvb+WPzDU7kUzGFUDcMLJph1IIDRds+ED5xAsszf/pLyKTqzRlYwCJZ37wMnkSAlszu
         fwsGDknCRR3DOaOlXRT0VOILA6bE971ZZBsR/C2Zv9dUDlkm/bUoOPCUPr/2t3bWWQ2g
         t7p1EmXPd2UraGQs/REBsuYNpU4A1MJrUbup/p87Sw/m29+yJAS0jM6EUEjrgyvspUx0
         hXqM6CbQ2mr5ibUz7wcnAtlJ2PHwWE1zU6hCx9HFOIAxrikem9iCUrnEr3byiQ1hNpH8
         /6vA==
X-Gm-Message-State: AB4q+uFXfE683c1z4FAplEn7U2UQcsVfEKo/X2bBoCaWPmcDJrk8t4XO
	fTe+l4kALUFgw2NCMDi0K0/4xLwYGtlc0yIqudmf8Yksapic7UE+sMARqbWcmSDQe88=
X-Gm-Gg: AZFdTZcDmveMAefY7Us4esL07qkN2NdQXNBb29IJR597ipnyXkCl1vgOKWtxZkr1z0q
	fjsZra7B83iiLqMTFQEkE23vJh9m/7+Wc15una8nwmxloOKdhFPktt6e1268fusIsyOIjD6NWXB
	gYzvYJXq1QbeBkKRE60zB/50s2R9yMd2tVclnllW9KpyNCrOadDdd/+eQMh4rVSP6EbxNNFMspA
	Vm/Fb2Z5SGCJO0rEOCbU9S3edUBPu7mHHYK5k2IjYAjdxGyaK7ejYGa+1xnJLZkHZuzNYtSJGSi
	4reEz/ZKp+nfcjYqhnY9watpFrLq9I9rbCrsh2GYTA+otHot9kVcs0fHrBFxR+MAzIic6ViNGIB
	qf5SYYC1oMYOChifXk/FXJhJDaFAgH7F0L3SLTmjq6GKhq61BIeW1xuSrVlVwFjWyLFd/vOBxcP
	itAd7iwDbNP306ecZJLnLjBvgIPnDmY8XKJrxmcLj4SBOQ0ywuYuG2Nd3uBMjloSLtAdIpcGHff
	CFcCGQX6cNNhfWJie1q6kwUv1kaYh/onw132DA4Y9IRazM+YEku0CMlFjdqwcgfjbBBX+lR+wMN
	4O9dFKRyf3nUr6u3U10vwhbMELPiwjsIimdrUYa77ltYeYABWxL4FXqjrkGsrYKCIgAeFRKFNMK
	OzOzDOi1yYYqk7ZQJA8BWsBUwaMOZG8IaIYsrn0bhRaKYQnMeEPriNs4mw4GdCHYrUQHAMA==
X-Received: by 2002:a05:7300:5b83:b0:386:b351:d5eb with SMTP id 5a478bee46e88-38a84d40137mr2771738eec.7.1797602522065;
        Fri, 18 Dec 2026 06:02:02 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a682d0sm32355997eec.27.2026.12.18.06.02.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:02:01 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Ming Lei <tom.leiming@gmail.com>, Nilay Shroff <nilay@linux.ibm.com>, 
 Hannes Reinecke <hare@suse.de>, Qiliang Yuan <qiliang.yuan@linux.dev>
Cc: linux-block@vger.kernel.org
In-Reply-To: <20261215-feat-blk-elv-default-quiesce-v1-1-104482a033d2@linux.dev>
References: <20261215-feat-blk-elv-default-quiesce-v1-1-104482a033d2@linux.dev>
Subject: Re: [PATCH] block: skip quiescing the queue for the default
 elevator
Message-Id: <179760252133.11636.8255552152816966348.b4-ty@b4>
Date: Fri, 18 Dec 2026 07:02:01 -0700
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

On Tue, 15 Dec 2026 00:42:42 -0500, Qiliang Yuan wrote:
> elevator_set_default() attaches mq-deadline from blk_register_queue(),
> before add_disk_final() makes the block device openable, so only
> passthrough requests can reach the queue. Commit 245a489e81e1 ("block:
> avoid to quiesce queue in elevator_init_mq") relied on this to set up
> the default elevator with the queue frozen and the dispatch work
> cancelled, without quiescing it.
> 
> [...]

Applied to for-7.5/block, thanks!

[1/1] block: skip quiescing the queue for the default elevator
      commit: 335fb7c7b897d1c31c4c4d09e322d1b973d87865

Best regards,
-- 
Jens Axboe



