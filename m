Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796786531;
	b=P7ilHrBJbMzUMHCQv5lgxjb+ZeZKvOQOAcWDoepebRFQ6ZRDqpQJ77mj+FMnqPe+0xXo
	 HWzoKO3oLXD5oDLsCoxWMudrHa339u46z8nrvy4+D7JN8/pCmzDEb3lg9+MGTfLafsV3S
	 mmwmCVxqGkaDJ/7zExHcIcglWiApl6IAji9MKcWIyKVhbV6Q0dXfDHiCT4O6c7gdKLVSr
	 3uoFBCNWBSuuWnQQFAIangpDiBY589eL9Vk4MwXuso+6CxxadCg4T6YDYGkFlWEB6eYo/
	 RPLQgZ0tmu5rDhnzR6bnlFuyuNVPoBjxsAsp9Qbo1N/VPPGs/+KU0vJegOPd01U+uvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796786531;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=GDLyWkm5q0CQ2IZL/6MBZwP3NDHipMg5qGE30Bbjqxg=;
	b=jE0Of6irTNnWoE4+zoxjVvw9vtE6KXbjVjwC5wCGVibNr2psvtjIeHcZN1Kbq/52+25O
	 CiVLj4r4dj9g4sYZ2PmlleRDIFFWZ1lAbLkob5jaVhFGVju5huj3zduGJM+8ayxrM9jvx
	 6sPiXK8WBesYgVGCuL7e/f7GIoB0RVaLYIDvHA8GhWymANfkFXs5uG5bqciguttxrV9ev
	 F7hCRAc4H8rlwVzGHsn3VxULpgS73o+69AwwW1Ro8ZT56B0Ray7pr0TEkGNOHt957uEvV
	 q4nK1VajjwqMlqX0aUa40ZuDRwscd14Tn4QjNGoBXI52RU/ro7VuuFe3084S4SOvP2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=GYS7Tf8c;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64B8A606A695
	for <linux-block@vger.kernel.org>; Wed,  9 Dec 2026 03:22:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64B8A606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=GYS7Tf8c
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38190551625so738946eec.1
        for <linux-block@vger.kernel.org>; Tue, 08 Dec 2026 19:22:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796786530; x=1797391330; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GDLyWkm5q0CQ2IZL/6MBZwP3NDHipMg5qGE30Bbjqxg=;
        b=GYS7Tf8cK8/eINTXBgzkUZJ7erQmWWK44O2VTzyApXQ8ThY30DFRqJuNEfHeSu9aAM
         QsFtw97abUrft+67wyKSWHcQlckSGGXgwLPGihcTzoqVgHg+/WBnZgTcCrHBa5C9aKSb
         uu/uHEyl0tKL5XWYf1GewHsGyDI7PFqkBTgmfuoRZ13bMVPaD5iwgSmtaf7r5++5qca5
         MxpK6mKBjK8FUc+4kt5AlMp4pVUBs7cl5gno3NobDXf0zewh/oh7jEaj5RfnVTEFPUPx
         RH6Lclt6LI9BHNfanWtyq+dC2mb/4krTr/1qydlnuuCE7cphvmmwwpE5N1ZjwBAqwLtM
         yG5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796786530; x=1797391330;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GDLyWkm5q0CQ2IZL/6MBZwP3NDHipMg5qGE30Bbjqxg=;
        b=DdIoFg963KsqEIFyB98n4rGxgvXTMVf4cmP/LCpuKxwapkq5wwCdgm4327AyajCzic
         XHQtvqBdPoxnDhkhcMUf+ilIinru3W9lt6BXRI7lMfcwCEfvvLTjfhRzeoJ6PUXp+i7f
         Ty/P+8S5Md7lnGNxOvcTwwsni9h6hDfpqP8XBLD4oMpVbu4KCGTYVTUy8u3q8mFhXLte
         zko3jiCs7DRUYEc3jI3hLXpOPpKbtop/Szv+y1hI94lNyefDNVUJB6BJMXM3JAvIUJm7
         Ihh/SKGuVQwM21KalfA6f4i4DG6Gfyw1fhdtph3L+5+ftLCbZut3upfULmFNAfK5CUyy
         rVZg==
X-Forwarded-Encrypted: i=1; AL+hErGkhPUKHI3PxpZskRQfYTkWlIhnE+SRYe24AU6+RmOcZwSwixtDRyDgp1Lx8XLZXX58QJKra1C2L1lj8Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uFRFIGc47WW2DtafcstSNEOI9gnYHf2BKF/UOJRS4IoSZsf44s2
	dCD/lTQx5HIDiqBousmWpfn0zb7f62/UPGt/z46YQDFW78kEhaaqBDfjk1ZF4JDkgUU=
X-Gm-Gg: AZFdTZeqAYUx4cXslLR9yVLk+s7XFdJzhGiBqhGqc0BC7K23CmwZqDmHuEuz/8+SHQv
	4Em4bLrnbvC0apTNPklGqKvxwJ3xObGtK74PsO8B7KQLW4Dp7TWPgxqCvwqUWixqwqGhxGpV+G5
	dnkBJrt7p6ifn8BHD0DreyWgRBEAOCK1Yh5i4c4EuTHFgXxTLJ6+XAeR7ZfA87ZiAJoWJssq8rq
	ECoULrgFiGIizbwx+q5DD4/r0AHTBGuloxd0hFRmOze7A6F+pWJM2cXCX7Z3q/CjlMPoLrRANdR
	Axrq4/nj9hdBfbNoStyoWbQrQgzqJx3G9OuT7XqMWID7qns+OeBXf6UBS5D/iT4dk5/SaYfs0pw
	itSF3P0WiH9Bgb9EVJEdWtCvnaPwgQiwYJzCf/q83dijtYgVY/a+7USYU84iTu5dbpFXyX9psRo
	zTtuhr6waX/Ea1mY7fcIAK9LjHl4zSayk0ySseXUu53x+rSSQvJRGAE/vcc6cPuublSeYS11jtJ
	v6C4fh2Kh8wTIKzLQkdu+8yReIte/DHHQNKbDC+/ZahI7Yej/LSl9XpP5fqaC0+kD4sk18fLpbK
	4njQmw/DJT55kHP66/uXgtCk1K+oamJe2MNk+3T6SpSxd6Up2aFs9tXOQrZgb+bwV5mxyvYhLJG
	9bhwIqGJf5W5fkARgNQ55wnhCniXOjwcqBHjavG1sWm46uDWlrvG2I3V25O2Q95L6POetjg==
X-Received: by 2002:a05:7300:ce85:b0:387:4409:ae3 with SMTP id 5a478bee46e88-389bc6054aamr1065153eec.39.1796786530510;
        Tue, 08 Dec 2026 19:22:10 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm6626247eec.3.2026.12.08.19.22.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:22:09 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Hungyu Lin <dennylin0707@gmail.com>
Cc: tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, 
 josef@toxicpanda.com, bvanassche@acm.org, cuitao@kylinos.cn, corbet@lwn.net, 
 skhan@linuxfoundation.org, rdunlap@infradead.org, cgroups@vger.kernel.org, 
 linux-block@vger.kernel.org, linux-doc@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261120153939.81178-1-dennylin0707@gmail.com>
References: <20261120153939.81178-1-dennylin0707@gmail.com>
Subject: Re: [PATCH v3] blk-ioprio: check capabilities before promoting a
 cgroup to RT
Message-Id: <179678652865.15559.13968532848838888069.b4-ty@b4>
Date: Tue, 08 Dec 2026 20:22:08 -0700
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


On Fri, 20 Nov 2026 15:39:39 +0000, Hungyu Lin wrote:
> ioprio_set() and the per-request I/O priority of aio and io_uring only
> hand out IOPRIO_CLASS_RT to tasks that have CAP_SYS_ADMIN or
> CAP_SYS_NICE. The io.prio.class cgroup attribute has no such check.
> Writing "promote-to-rt", or its alias "none-to-rt", to it changes the
> requests of the cgroup to the RT class.
> 
> The attribute exists in every cgroup that has the io controller enabled
> and it is not hierarchical. A user that got a cgroup delegated owns the
> files of the child cgroups it creates there, so it can create a child
> cgroup, move into it and write "promote-to-rt" to its io.prio.class.
> Its requests are then issued with IOPRIO_CLASS_RT although ioprio_set()
> fails with -EPERM for the same task, and mq-deadline dispatches them
> before the best-effort requests of everybody else.
> 
> [...]

Applied, thanks!

[1/1] blk-ioprio: check capabilities before promoting a cgroup to RT
      commit: 141669fbd4f6ae7f6923c31e621d77ad5a3c760b

Best regards,
-- 
Jens Axboe



