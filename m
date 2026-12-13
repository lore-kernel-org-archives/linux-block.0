Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797122197;
	b=NmZ94ESGc1trlqyPoYAMFphcmKsAH5dtibbxP9zp+htyMadDj1B+siWHDUfJhNGlopo5
	 2zu3uoAcZBPvSGamuKi8NsPyY/AcqHHmOZFo3+rDGz+cPfSHO4npxuuOSDsRPTz/oPyYG
	 y0wtgu7EgqxqhBmyUC9j+xhPRDvmE2DOUawbZ+y4YiA7eSAXt8rq+HFHdXzavEnqg338C
	 huZv3PEt4P0tRsBbpk6frrTQH6MHNbGMVyd20/9XSby+UWvnHJq6HajxlKsK2oxX//+T1
	 FHN+kPxnaKwlhTpehi78qDZ/n2ipOfDgUh6uuesNur5+D1O1X2zWNR/MJnT/ESS4kmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797122197;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=J8+p12TFv8chuublNVfJDgBlLhnAOAIcnmPr9T3WguU=;
	b=gmvXMoG618nBosU9Yj/qqOn4nFyK1kaEzDFLKb4zXTKfRj+yBfB7vlIMgoCB76s8UoUz
	 RwVDgej5tlBSfnw1ECfpjX4QRrucar3X/a2HGB3KE49ImUcmviNJcfoudO/FRFEqZUiVd
	 stweYtZLQ91lgSaZLLTjAHR3Xpht0v0OjOPHvgobGVljMrjaPhuJMsFPWU5u65G9pYy6M
	 6OzqZSrYJwjTVe1+2E7QJljgOv3bhYgSmtrllnTUOeRJsRJJlt8xT4EPFQn6e5ynCPP/G
	 udMB+D8PsBUerYJO9pH05z3JZUyl0ntkAT/7Ow3OfnX3rWHWu4F84kBUSSGU6CCuJRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LomtB2AK;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EC8E606A32E
	for <linux-block@vger.kernel.org>; Sun, 13 Dec 2026 00:36:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EC8E606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LomtB2AK
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f04e3bf46dso18134185ad.2
        for <linux-block@vger.kernel.org>; Sat, 12 Dec 2026 16:36:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797122196; x=1797726996; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J8+p12TFv8chuublNVfJDgBlLhnAOAIcnmPr9T3WguU=;
        b=LomtB2AKmNQJfqdKuXF+dxmMrjw5QlzA06D3tzQaOPawNCQrgitR2nn9xst/VoEaBr
         hG6kYOxLSTQaGoe2dj90L3gE3UxJWUQ2qNWCjEP0/sRVCadUoV+GUu4f9fmk1MqtsBGH
         J79QcA9OAOA7Uuqj4ohboKXLPwIcNu+NtZY64VPsi8lQHpbGsEm9JdkJSQK/ogo6Lk3H
         bkTW4j0ky/8GBENRrIloDkmnQkiAjcwzyoYzt8j7oAGKgCuNtWWk5kKl5MEHeMO6BOI2
         FjHQ6X2O2UwITJ+bo2NchzEXZhAYbOuzy0IHwe2aznL8OYtl6WBB9dy/LoSgZwIx8K64
         9tqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797122196; x=1797726996;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J8+p12TFv8chuublNVfJDgBlLhnAOAIcnmPr9T3WguU=;
        b=LYGxaAf6FPTfHewmJQnRdAUkQggTLqVtRF3T99DCXWr7+vVhvQWsi7rDfhDoDfGPA3
         JBcmTmOON11Zrq7XCFxYF+prL1RrPfYNLU1cKbKCa6hLRFLbSbpGGf59Sd5T4YqEyrnq
         JaOv5zd2rmAblA31695HzzWXmKhrPDPLD/06ieteAyvNVFHiuPL99n8p5ymBK4JKVgNK
         kg/gJhqXDXvIduXHzB9z4zGvqwCtsW3VGs11csXp0a886M15D/CY1nm4eKmJly7WRJyl
         4CJhBTEy3xqQDAcM5mwP6NHx2/JY0bJ7Bhkkn0wT8Pnf05+eZKlV7xL5Sq9vM4KErDHU
         ACsg==
X-Forwarded-Encrypted: i=1; AL+hErHkVIy2mLNYCz4LUAwDhxui4gZvRgsB4quLFYwO+O4K0DHeiWCj+X1ljCu68mSKRfPkuy6AsAoQRmok1w==@vger.kernel.org
X-Gm-Message-State: AB4q+uEkq7NxKHt7TTmYG/IvDnPorWENQEsxI3CRyCovrA5r+d309iZ/
	RshfA+KvkLhnYCiqeo784Cz+mXdegCbaKn5PCKDpQp7o5nSHw6AutXq/
X-Gm-Gg: AZFdTZclAuRM7xpshSVNX2bwJXN1Pc0LIwVFTHCYiL1nWTNxQ1JCAJ501Cyj8KMbCB5
	u38GiXxAWAlD0U6+IV3lR3Q8ncayJ6K14D9tqOqPGkS9nTBHwT2KBFRO64TZdWD7Ks9GSeBSRkz
	x6XeCo9KdY6ug8ZcnHYJgWfgKXJh8viSUz1214fwyXUCMOeu5x7WuXi397lCfkuDaDUqEXD2PYr
	7cdEK/KR2BnKHPkxf/LflxpWJesIR2Lq/oYYPSTFDqDw/OoBz2gNk2xzb/DPTl2fIJqbTxmGlHs
	ck2/fC/7bagaGNZfFBrEwB/P1ci14RewP6iXgQSTp1d0HUV963lB7MaWUpKpH9C7nztUEIhxdZu
	0LiwvE9KsGvXOZycWly+lyEvuqDMsagvEszWD08VCilvTP2Dc8/LVZe2VEN1rXl1XT+t1SykaOs
	LcN7zdt02mDMe8o5KnU0gM+ND3uq7EyEaL3OAVZiYp57Ie1T0ZREowBxIw4bmvgISAGmYH2bWgA
	dQZAabOVI97HaAnGco+VRquhDrC2/7SHIjPml+SPN3c0wnMyOxNFjMvkE4bdI6Sfm5wYYEogL+k
	vaIQ56o18gXSxStX/mxkGqcv92K6pP+ERjxoIqdYcExLUIsto2g=
X-Received: by 2002:a17:902:d548:b0:2f4:9703:a118 with SMTP id d9443c01a7336-2f4a93e8df3mr16571885ad.18.1797122196483;
        Sat, 12 Dec 2026 16:36:36 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac5:55f0:18be::277:27])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b9c04dsm9360165ad.62.2026.12.12.16.36.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 16:36:36 -0800 (PST)
From: Ding Feng <dingf3ng@gmail.com>
To: Jeff Layton <jlayton@kernel.org>
Cc: linux-fsdevel@vger.kernel.org,
	NeilBrown <neil@brown.name>,
	Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>,
	Matthew Wilcox <willy@infradead.org>,
	Jens Axboe <axboe@kernel.dk>,
	Benjamin LaHaise <bcrl@kvack.org>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Chuck Lever <cel@kernel.org>,
	Miklos Szeredi <miklos@szeredi.hu>,
	Amir Goldstein <amir73il@gmail.com>,
	Tyler Hicks <code@tyhicks.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Jan Harkes <jaharkes@cs.cmu.edu>,
	Dan Williams <djbw@kernel.org>,
	Vishal Verma <vishal.l.verma@intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Suren Baghdasaryan <surenb@google.com>,
	linux-nfs@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	ecryptfs@vger.kernel.org,
	linux-cifs@vger.kernel.org,
	codalist@coda.cs.cmu.edu,
	linux-block@vger.kernel.org,
	io-uring@vger.kernel.org,
	linux-aio@kvack.org,
	linux-mm@kvack.org,
	nvdimm@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-ext4@vger.kernel.org
Subject: Re: [RFC PATCH] fs: report writeback errors to fsync after a synchronous write
Date: Sun, 13 Dec 2026 08:36:11 +0800
Message-ID: <20261213003611.85837-1-dingf3ng@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <9be145a514f2d784195d978bd2e28ed2613c1fd5.camel@kernel.org>
References: <20261212150819.32498-1-dingf3ng@gmail.com> <9be145a514f2d784195d978bd2e28ed2613c1fd5.camel@kernel.org>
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

On Sat, 2026-12-12, Jeff Layton wrote:
> I don't think you want a separate errseq_t for this.
>
> What we should do instead is just take a sample of the inode's errseq_t
> before doing the synchronous write and then check for errors vs. that
> sample after doing the writeback.

That's better, struct file stays as it is. I'll do that in v2.

I think the sample has to be advanced, though. If nobody has seen an older
error yet, errseq_sample() returns 0, and errseq_check() against 0 would fail
every synchronous write until somebody calls fsync(). With
errseq_check_and_advance() on the local sample, only the first one fails.
fsync() still returns the error, because f_wb_err has not moved.

> The main difficulty is that the vfs_fsync_range() call in
> generic_write_sync needs a mechanism to tell the ->fsync() op not to
> check_and_advance because you plan to do it yourself for that case.

Would a flag in the datasync argument be OK? It already reaches every
->fsync(), and the filesystems could pass it on to
file_write_and_wait_range() and file_check_and_advance_wb_err(), which have
about 35 callers. But many filesystems test datasync as a bool, so they
would have to mask the flag, or an O_SYNC write would turn into O_DSYNC
there. Or do you have something else in mind?

By the way, QEMU can hit this bug. Since 10.0, with aio=io_uring and
cache=writeback, it sends plain writes, RWF_DSYNC writes and fsync on the
same open file. When I made a plain write fail in writeback, the next
RWF_DSYNC write returned EIO, its retry worked, and the fsync returned 0.

Ding Feng
