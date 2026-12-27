Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798387894;
	b=O1RzO8Was0Z8NlUWQxq2mmQBktEY/v7po5OSkgrmNym4KuMxUru7VisOEmR8VzLjfBH/
	 EWCAcI7nJTZd/oqeYe+3oA9LrFEXTi8sSp5SYv2OMJQcNmNKgceJY9Rci4W6RH1+Hm+B7
	 4FiiN8vj9kMsT808AOjkTxG9X44ZlDn7RhIGa+22MCO36R7br8UzmPboikruePJUCZpWi
	 UI9qrnf76GkRk6KanwC6DarlKpXrG8erVIlOlrs5mpbrwchMYPZjV6DJLjPLu5ejSo0QX
	 dk7U/mxWZajWZNsg3mInktLfDecU2YAVQ/fLQFy0vCpUhd4D+0G6eaGNqZWX+AIqtUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798387894;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jCnspD2AhGC5JWKQWZhJpR+QX+2NXb7Zx8UzmUFYJMc=;
	b=S0ajQFyNOFoQ7Qs1QHCLdDfEJDHa/r2qn2s5DIgWP9rB8u/HPTsxpDJndfEiZVxohz47
	 X4JzQ81VRYaFvM56wHtXN8m7y377SF+YWQLjlD9Q2/IVKmmK3EE4P1j1IOcMsg9hYs7tr
	 ZgN7FVLDT1fk1f4ZYE4Tekq5+HhT74ck7ZTT3EpyieeF4dLOtgtbgXlqCHU5BGFh54dfy
	 M8qKC/2BIsA8p6XkBlCej5T3BNnDfIR8M24usOhwalSFFdX33p55f6bpziTtx3s5PFWW3
	 Z/qH4SxWvppjL61eYoPz25nwH7vz7IaTLsxyflt2aLRF8ngho88AdD0+ipxur8AZQ2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="R84OlHE/";
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F28A606A31A
	for <linux-block@vger.kernel.org>; Sun, 27 Dec 2026 16:11:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F28A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R84OlHE/
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1d1abd4ecfdso3127784c88.1
        for <linux-block@vger.kernel.org>; Sun, 27 Dec 2026 08:11:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798387893; x=1798992693; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jCnspD2AhGC5JWKQWZhJpR+QX+2NXb7Zx8UzmUFYJMc=;
        b=R84OlHE/3Hdzl+efkMr5H3ZpCKbDmsk8umakj0uYhai3gr5Q/WMgcKyu/R0CUxslWB
         h9KMoUPSodS9go2GrGhQTweI+WpDmzT5W3ZfsXcbGmPY0PmQJQJEH/pb+75P5mJ0IVmq
         Je6k0jdebIcHB7MSIvtVtj6R9VhmGXZXa36KFFEcGKHpA2wXcE5A/AWA1nl4oYdKCOg8
         Ktr8LPRpv6MPIBfucRHJ12IQMnIcJFhUW6BwoXD29c3gLj1Zie6A64eGS12YI5EtImPb
         Bwszmh85veaW3tLHMbTPRnT8C0LXciU5Rlp0bfKcOqHCshrtlulz1Nifhnl8Kk05JGTQ
         yY9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798387893; x=1798992693;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jCnspD2AhGC5JWKQWZhJpR+QX+2NXb7Zx8UzmUFYJMc=;
        b=wtIVHo2zD6TiDY2H/w+IjBgzxuuhpNmfB7IxCZW2HuLLf4BlyB/rlYIoJsjkEZNsla
         SX5DrDfKHNgKTsEm1M1bqxdwik++SDdB7PFndv1ooDBnrTaYdTInQV4B3Itl/dOdTGVE
         /LhJvaHfFQCesJIhQEJQ8YsR6nyvIoP+mfYWTruTy5NMt+9ojg0kRhGYd9ext9OGoF5C
         DunZvhHSeTyxL3ETqvO7GDfUp8tHFtmO9O9YPtZpw08Gn4zQQbifjdb9pAAdQI08ICsg
         19nYlX6T/qKNbmFXGZviaNolJZqnBdRpu2/e8E3SS4zb6zY538hNl8SHjbfqcURPzX6b
         so7Q==
X-Forwarded-Encrypted: i=1; AL+hErH1sJCkXk51eKyATgdcn7m2wgfwOlxo35jhxBQqCAZZ80RuficLH86d827JeWUZex+iS2tJcAb5xX0t1w==@vger.kernel.org
X-Gm-Message-State: AB4q+uEsgI6keccnbJRMhEO5EKvmt45OzDyCuevLwlwDLVYt8Srgm1Il
	KH5n9yvFymyHY5wn8Q1Y7l1rlqoAKzq+e6bXWNDginKuwO8rhOxvPwov
X-Gm-Gg: AZFdTZdmhc8U2SOr4FU/hWpV0004BuMpPmS/pUkqVILxMsjEpHAFHiCgTGsS/XYsbuB
	xbXlRtrTGX7kivLf9OQ0Nv93HR4jynQeahGjYzhKBwRkvcPV40lxHJLoyLqZ1bNjh3p7p7ePyeQ
	QslOhTFnZoL17hDkAaYo6KDc+zS9VCiu0ahVw7gzdyC0zkiGhQ3nRVasEk0K4Lx8i2cTmIEGI0O
	2/6ZRGmhCxX27FIFxPsJ4L51CKXqc6Ks832TPIhjs8e33420rIHvVeCO998C/g2CLEjtoWIVysK
	HEDdiDrlGNIAIU5LsTkVh9i7z9tJ7nrn2lH+uGSUI+NoGKCWMOLLrz6zPLlsDTWDV2GhozlXEot
	IcGt4k4PL65N/kmrNH3ZCOYwfctAMy/wZ5fNVWni/Gim9TLcN/H98uFbJx34fokI6/PgjcdESA2
	QR3v11SfU78kjv+ivomNiV9w2WcfeFLdWGjYje+DwWaSCN1e1q6q7/NX1OeaDY7XhPI6xue2zR9
	XjjGp3sgVlzp3gX2Zga/UgX19VIzGAtEVNM0sD3P4C0phjMTjNuck4dSkyIpccKb72nFqnMM5bT
	kRU2UoZ2e3jp2wbh34tUq8UFEi34K057nIzbGBnjVU22JLKg3lPsXE/PVFGxerHO9siiN3zQWOb
	Q6vdgfvHavkHA
X-Received: by 2002:a05:7300:1157:10b0:38d:1dbc:97ef with SMTP id 5a478bee46e88-38d1dbcad07mr10492532eec.16.1798387892779;
        Sun, 27 Dec 2026 08:11:32 -0800 (PST)
Received: from anon-laptop ([2401:4900:8903:521b:2e71:6672:3c24:e06a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm54441717eec.0.2026.12.27.08.11.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 08:11:32 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: bvanassche@acm.org
Cc: josef@bacik.io,
	axboe@kernel.dk,
	linux-block@vger.kernel.org,
	edumazet@kernel.org,
	syzbot+95c9d8eea222a3da64f8@syzkaller.appspotmail.com,
	syzbot+9b95ff76ab8e05e53422@syzkaller.appspotmail.com,
	syzbot+d89dddba22e48805d194@syzkaller.appspotmail.com
Subject: Re: [PATCH 0/8] nbd: Defer request transmission to a workqueue
Date: Sun, 27 Dec 2026 21:41:26 +0530
Message-ID: <20261227161126.1780114-1-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <0ff3319b-25e1-47e6-8eb0-d4c85a52919e@acm.org>
References: <cover.1794865298.git.bvanassche@acm.org> <1797494506.0dfd8ce16162@bacik.io> <20261227132025.1634717-1-wahidzk0091@gmail.com> <0ff3319b-25e1-47e6-8eb0-d4c85a52919e@acm.org>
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

On 12/27/26 5:43 AM, Bart Van Assche wrote:
> Thank you for the very interesting email! Did Josef suggest these
> changes by email? I may have missed his email.

Yes, on 17 December, as a reply to your mail in this thread:

https://lore.kernel.org/linux-block/1797494506.0dfd8ce16162@bacik.io/

He also wrote that he can send you his patch.

A correction to my wording: the three things Josef listed are the build
fix, WQ_PERCPU and the read latency. MSG_MORE is part of his patch, not
a separate item.

> Do the above tags apply to a modified version of the patches I posted?
> If so, it would help if you could share these changes.

No. They apply to your patches as posted, with one change: I deleted the
nbd_reclassify_socket() call in nbd_genl_reconnect_sock_cb(), without
which the series does not build (item 1 in Josef's mail). The syzbot
results were obtained with exactly that.

The version with the three changes was only used for the performance
numbers and the stress test. It is experimental code with module
parameters to switch each change on and off, and not fit for posting.
Josef's patch would be the better base. I am happy to test it, or your
next version.

Thanks,
Wahid
