Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007865;
	b=e7QXNf7C1kBhsnf+ewDknYY0acozN88aZREogHois/qMHaeL30P67evDSgU4vUXN4Cxy
	 XdTUNo+5DjVLOGuj/F7Acd2JnQXergECyZmM+xMK3+HdQfndIHGIxkMl80hkWhoT3P+Ib
	 CPqh3zL4sqCDffSRw6kRu5NeAf8xOUOQD2TOHIKjYmnjrfOGYBOvl2VaVnROxnAdw4SxD
	 9P11qvGEADiC2VImAO1t+5tThMeqMycEpwl+1Jm6/bPds6sMqRnBdpHwzhHO+91mOjJ7w
	 LNCbJLJlqRNb2aihVXhLkIer+XS36FjmdRlZ492LS25NF/4SOcEBWx8sCIsnjoAcCxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007865;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Subject:To:Cc:Content-Language:
	 Content-Type:Content-Transfer-Encoding;
	bh=zFoYS9bZHMW7/HpzRS6bWcEr0DmqrP8ZFeLb8UwRyZo=;
	b=M9Zg8n4ZYhLJv3E/JfrCFjEH6uEAtyaIiuYRSJ+UkbNORwQqL6cVuUtX2nwYT92yKxLj
	 3n4Bv92oerUbkXUNRZrfBYMwo7JPjZ3Gte38G980PAlyywipAN+6eagZ4ePomRX2aff4P
	 mf8VjCDdNHYRBqFQFOSK7SskHQOKduR02TaqAOtl3lWIs6+DmWlOXLismSITY245u+eX3
	 D95WILLr99jt6lS9TmQLNLnc2jztym4loiyYuNURBxDcJa5xGqH5BDolBdP+ItWifLz2w
	 8CsIiHLrJ3MvwUGIkBCogGhdcUdOwhq4li3RAB9yJsho4tbciyyMCpYpXJ9eohRQ0Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Sz7sUQyq;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60FC5606A31A
	for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 16:51:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60FC5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Sz7sUQyq
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1a2af4c8d00so2250625c88.0
        for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 08:51:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797007864; x=1797612664; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:content-language:cc:to
         :subject:from:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zFoYS9bZHMW7/HpzRS6bWcEr0DmqrP8ZFeLb8UwRyZo=;
        b=Sz7sUQyqi4QjShDMUjM8k2eBUl72+inuAIpYXaqRk7EeL4STZwlh58Rz0izNnr2wRD
         BgkdTcqc439yZxg1a5ns7EvALShhGFWjBqMjyspiitNhM4EQgnxKaGLdiuvMAuSUOL35
         ewZMFj2EzWj/l4Lark6kKZeNIEh8Y7GJvX16yy4lYj1CLM2f+vqQ59g+Je5MIBy/QPlU
         szYXDNYprybhV4W8pTEaYtTrt8CtMtevzl+vhFnZKWaaV1dEe4+dxnd1KBhKI9rVcRWd
         MRCKJ/7CFRdWa4AifT8rwQyOxjcTIzZ1KL5B+URacbKL35I9FK9Jus+hTsoJxejH8HFA
         am7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007864; x=1797612664;
        h=content-transfer-encoding:content-type:content-language:cc:to
         :subject:from:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zFoYS9bZHMW7/HpzRS6bWcEr0DmqrP8ZFeLb8UwRyZo=;
        b=SmaemuSdIybOqkv3N5aUN/9JurTF942Jx4hkvY2c5J6D57DYf2WYSwCInKYqXZCAHM
         0gymY4J79B8OdlcZ3zynF6x4J7DMNnRnFdD7TWmLHCF/CR6EF/sFzQlPy2Hy/XH48DPT
         dlLIkkSvAx3oQbRe1jx5cl79PufDhjdoLf2pkHDRnl+2wKZrfdxyIkZJFWNbI2zhHYat
         Zpr4i3VFn6zWdekRicJcWLBiA5BNpCcvPeMwOu/RRG9xuaOKpqQ2NwiM9Gsr7iLzgMu8
         Ry1WTdAdiIrltz6LfW3gSG3vC3cD1w6rDUhPJxjrxuxerPdmKazBdXj0rQ9yeuaTorID
         qpXw==
X-Gm-Message-State: APuU4Z9BTOWsrtXpKuJgmq5EpYCpqLP82lqShIYpxbH0N82bITRuTE+y
	X6t2OA+mACzig4p2ZivvqvvgpAPqgx9FZRCINzUxt7f/43g+ZcLAdQ1LHFv7gt8UOtLRrNVq8wb
	y6BHJtH4=
X-Gm-Gg: AZFdTZeJ8eFKqPxDB5NCdYplL4+qonjaAM+LrL02A1HHHJNqDWTlU+4WCPU2CRbDUst
	hqJ4FYxSO4PGa4RB8SpFpnGcs6zDiy+UK9bbS4V79r20IWI5S1w1OunE4DeSuxQMSEX3h3k3OTK
	U9z6AWjoVfYcrz7Kkld2URkhjw9WXdUsZL7afoEpwWAek28A+qvthsWqWn0kY4p7h9OsbAMlNsO
	j6N5TDuCtiULRuR1weddmJ6+0YnvCDRyHHqG26zQWt34Yvo1gjzGYPN93a8wlCE3ewqwmMC31kY
	jxdHeD7ZSz8z/hUYmtWOibQkxycoahVsCm95qhi18pzuC7mPVYCVYy4WuQPNZgxpj5DLT0Q/UJS
	aS1KSbbh1qxs+FsHxsLvPVPS9OkbJVz7639COrs0woqG6qsqp+RGSel7+Mm1IoezV6wLYTx/t2R
	WbTjUlxjEKZ9VU8O5ErhOfzxmSKc9n50xAzakprWONL8TqF4HCo/eiu/vodsjQtUaAmgsbPrkqK
	AOusyysJGsqarBu/yxlveEEnE2UXXykw37Ru6dtdPWVEY4UaJUFLSsbFEsIMqDmzFBHSGony0+x
	RWSZBI5iZ+nPtzrn7YmKoPvciXHl763pl7avjSQvX/qcXHp2ggGsp/e1RbocFGqh+8VvEdGFLdB
	PCJ1DBmY2uGlzUbaes9018bG80jZkSABExqcenJpSf5jc0tJ1
X-Received: by 2002:a05:701b:428e:20b0:1b6:b42:34eb with SMTP id a92af1059eb24-1b614da5e39mr2820892c88.20.1797007864338;
        Fri, 11 Dec 2026 08:51:04 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c0931esm7549754c88.6.2026.12.11.08.51.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 08:51:03 -0800 (PST)
Message-ID: <1c6927c6-9b95-4d48-a5d7-c994bbad4cd6@kernel.dk>
Date: Fri, 11 Dec 2026 09:51:03 -0700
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
From: Jens Axboe <axboe@kernel.dk>
Subject: [GIT PULL] Block fixes for 7.4-rc7
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: "linux-block@vger.kernel.org" <linux-block@vger.kernel.org>
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Linus,

Here are the block fixes for this week, much more calm than last week!
This pull request contains:

- NVMe fixes via Keith:
  - Quirk for Micron 2200
  - MAINTAINERS update for a bounced address

- Fix a NULL pointer dereference in zloop when restoring a device with
  a rejected zone file.

Please pull!


The following changes since commit 09dada7837ffd45e1622a56dad1b01c609a91d01:

  block: copy BIO_ERROR_INJECTED to the split in bio_split() (2026-12-05 07:21:22 -0700)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux tags/block-7.4-20261210

for you to fetch changes up to dd8500db342b66cad6ff2becfef4325b0459d635:

  Merge tag 'nvme-7.4-2026-12-10' of git://git.infradead.org/nvme into block-7.4 (2026-12-10 09:21:18 -0700)

----------------------------------------------------------------
block-7.4-20261210

----------------------------------------------------------------
Jens Axboe (1):
      Merge tag 'nvme-7.4-2026-12-10' of git://git.infradead.org/nvme into block-7.4

Keith Busch (1):
      MAINTAINERS: remove bounced email from nvme-fc

Omar Alzand (1):
      nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for Micron 2200

Priyanka Mani (1):
      zloop: fix NULL pointer dereference when restoring a device

 MAINTAINERS             |  1 -
 drivers/block/zloop.c   | 13 ++++++-------
 drivers/nvme/host/pci.c |  2 ++
 3 files changed, 8 insertions(+), 8 deletions(-)

-- 
Jens Axboe


