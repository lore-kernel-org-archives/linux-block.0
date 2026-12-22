Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797930382;
	b=Xt8+8HCkMM7LO8sZGlmBGujPjz2ftYtttc9Km7LMM3dZhcv2g+5FR9Fxg+ecxDekmdD8
	 7aKo7SGMYIKDWQVOEEnZjF6Mnj9bgglp3spnnxSe5Q/byqJJJRNuErRQ4L0fqW6vyF+MD
	 0Cb/PF6PmBGC9b9clRytMG6AihZrdi2ILr+IZGlbhjHIn/0MCRvdSXUiE1M9gqW415dG2
	 Dxx6onQPQJsIIaMFM6Xcsn3XnTSGCL4oo8XYBX+ssoAC+ZOFW8E64tc7KZz81z3LXp6s8
	 2o0Z1QXvwEK2wk5gqCu0Up23499jCp4w2Yz/aDuEyjvJ529NOrnK6QEKmx8AH+QmuMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797930382;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jaKEGygkDGH4+YV0ZWUtqYAgctvsqipm51CxtY+WgO0=;
	b=etwo3/zXXZlC5WyVb6mzIAK0f0G9z7R5FPnfNIqX1I65ZWPH2kFMuRSw1qabHpw2XeXC
	 GDrltTRcH65UoKII5RB+XEKyx93BexP+FUoEH2ipQePbR/mvsXRZtC3PWqffkG0Urow4V
	 eJFcvPcfzvaiFVlPSiAzoKDk+5UEz2r/+y8vOlDhf4VJ+f1MG+M1k6nfKiWVPFvXx8GN/
	 7gq/kxi5jU//FU3uD4QOeUrornPchUQWKDHeApspO38BkWignClPejMgB9NpOAgkYIO2m
	 OUVYgYxhR55CSZld6DMfkE60t02MaE/qM+LGHlvAl+BQGRjNuhuUVmPY7J5VLgaIZUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l6aC4fPo;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2C42606A31A
	for <linux-block@vger.kernel.org>; Tue, 22 Dec 2026 09:06:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2C42606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l6aC4fPo
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-3282db206d3so1244375eec.0
        for <linux-block@vger.kernel.org>; Tue, 22 Dec 2026 01:06:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797930381; x=1798535181; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jaKEGygkDGH4+YV0ZWUtqYAgctvsqipm51CxtY+WgO0=;
        b=l6aC4fPoaDnywypzrlrbu2BI10Ipzs92BXdYs/n6lemPDAnNHDYhDLeKk7aY7vwkV0
         6/9xycyTuNCX8hDf94Hr/Dl3loL0jBqlqfZ1y8PP3QcF2BVqZy75FyCnygR5ofBm2UNq
         rIzgwsUeY3R5ENhfXqTtIPZIVyLcoVQbTkItISHb4F4ZChFGsl7jWQSi/D+/bpgcvcNH
         BYvlbPSLRpSIVe9yz3JnTBDABWvggA6ZsT4d1lH2Liwz5GLIyYW6T7O01qWnxozD4M11
         eqXNXLHu+CFYzE7sb8ycM/hlzPpvMJLMzC80LiPZcS/od3lYlnALFepPR8hjEIt0AmZ4
         CYJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797930381; x=1798535181;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jaKEGygkDGH4+YV0ZWUtqYAgctvsqipm51CxtY+WgO0=;
        b=GfbuL7FE44RPKoUrAUy+sr/k7pl38IPumwQi4FJmUP9gZsVj7MMTxvYdVLS8TElk3C
         +tozKw16UCOp+FaB/gA6JXTySMeRsOQ0fJ+eYKBtR5xv31SA+YgpMENkr/7RpLioIwUN
         ZipA83lj4J7gck+AQ5b/kCbmUO5tMHVDvqWizM5IxtrP8h8+o1uPDW35CKVXtHBxhRN3
         3Sdc9d6P3E3aW5SOrK/5vS+mEaIWHEMoynYLRbB3WhlWyIuUHjyxijdsjrGpUFYBFwf6
         s9SHux59NVxouU+Zumxme3001jvAYAkLM8ktk+ZhbFF1RtsYr3FTCnIVf2CvfWLxZ47q
         ox0g==
X-Forwarded-Encrypted: i=1; AL+hErFox1WWDPwyUSMC4bKJwZkQsUKOQFwS+Er8ByNttYKb46LIlcZva81HPfroZcNew2giZ5PuatwS882bWQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGf3+juwAF8BhooE5DNBNYhdPSNft6fSr5P6zJPpPA9zUBBTJtj
	sqO74RmtQ7R8YqWZug0NkKxH3G1C+vbMPAuCNU01+TqrWRtzt1F+HitD
X-Gm-Gg: AZFdTZdUdTrkgInTeyCGZ+4ljxPxm4cxqNMq5iJHdr0ZsDGdxfrHCMw0YTEOdTl/zck
	F0nDzcv32Gw8vOn9g7djDdX3hLPZqGACRVfW+Mx8f7pv0pcoJ7DRXsyHPMqo//9UDpAP6NijXLc
	VkL20D9wlxVUCypochb10/J/v8nD7x7Fs4a31MIms3EhWftB7i1CNFUYcJmGZSCohikhNuaNigf
	eEsmXMmC1Q4cKDu7zcdLFL/MNRKBiW5nwCguNmCInJtiIW0V2lfW+peliASIv8wIcoRJFz5YJSI
	0+ogzifInrjk5zIurhyjIFDRJbscp93kr3+BkzKI6KDLf7MrpXurSXBsA8W4xRsKo08T1IlJhJy
	iQ2/NJ4wnpkbAphkzIYDbkYqGsMdvkr6yuLu3sErrN52igf8OxIGybiVf/Fgc11JdnwaU9lHUOw
	gyBK01ykmYzRvefTJGUU4vIBHMJdrsqGch6M0xScWityAjv6kKfQUwDHdJIG2Z7madlXdVWEGAc
	x5j3ogj9ldbHvY3hHTFCDhdD8lD5kgDsASifTa/ftgpB1SOW0q+ubGafNfBIFosyasR6P+TFWUa
	tmltsfSdCdC7QuBv7ZdmNq2WZuGw2ml/DtQpguEX6mGJEN/gKSrVkcFCi/7/SqruNSfhZXQJ0Dm
	XefSzTPZA1D+7DfOI2YvWi1N4c9zDrsGjNvwJmNvZghtXZU0MRg8v
X-Received: by 2002:a05:7300:d70b:b0:38a:9f0f:35df with SMTP id 5a478bee46e88-38b27aebe58mr2052242eec.28.1797930380684;
        Tue, 22 Dec 2026 01:06:20 -0800 (PST)
Received: from greatness.localdomain ([117.205.38.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36374fsm31335751eec.16.2026.12.22.01.06.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:06:20 -0800 (PST)
From: Soumyadip Saha <soumyadipsaha1990@gmail.com>
To: zwwe1f@gmail.com
Cc: hch@lst.de,
	kbusch@kernel.org,
	kch@nvidia.com,
	linux-block@vger.kernel.org,
	linux-nvme@lists.infradead.org,
	shinichiro.kawasaki@wdc.com,
	Soumyadip Saha <soumyadipsaha1990@gmail.com>
Subject: Re: [PATCH blktests] nvme/085: test a file namespace on overlayfs
Date: Tue, 22 Dec 2026 09:06:01 +0000
Message-ID: <20261222090601.197534-1-soumyadipsaha1990@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221-blktests-nvme-085-v1-1-zwwe1f@gmail.com>
References: <20261221-blktests-nvme-085-v1-1-zwwe1f@gmail.com>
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

On 2026-12-20 16:53 UTC, Chung-Wei Lan wrote:
> Back a namespace with a file on overlayfs and check that the host shows
> it, with the size of the file and a logical block size of st_blksize,
> capped at 4k.

Tested on x86_64 in a virtme-ng guest with NVMET_TRTYPES="loop tcp", on
nvme-7.5 (aa83af9da4f6) without and with "nvmet: use vfs_getattr_nosec()
for the size and block size of file-ns" (v3).

Without the fix, both transports fail as described:

  +the host hides the namespace
  +logical block size 512, expected 4096
  +size 0, expected 1073741824

With the fix, both pass: 5/5 runs each, and also with
nvme_core.multipath=N.

Tested-by: Soumyadip Saha <soumyadipsaha1990@gmail.com>
