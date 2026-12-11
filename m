Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797030220;
	b=Yt/fuHkvV2FaucoYIxWe83RhaJbms0/3ZwJOO56nKFPiiW8oNsGHaG/ocJIAZDMZ4Lbh
	 Lk5cxIFcMzGyrRO1soYMWQw7+693QYqCW6kHzas8TF2+YQXyAskL/8Y2M9RJojO+qwqO0
	 SBQiuHtCPQKoGSmbr1nZoIFJVejGW5wHmrP9kKrggoBoarCdSSk0ipVH3dx+TepZBnAKx
	 xHkjr0MIXqmxcerqOUd/aC5mSIIy6oVJTK9dlpQ4OInXxkSyQymYTRCJk9oN9upqSaN07
	 IplQU0p0reYPdXpdLsP5wIsDcfTlkXh+B/Zwbdox8uL/EOpWGgVG9FJRB/c6BcLoM6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797030220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=hxndEqSNSlOkixTmarP2MQEciSrfD11EHCTV+SoBOgk=;
	b=cRN0RYXEZCMOx/A+C8xTYF3x8SEotszX7rXYu+O+SDUKV33WrAgjPA4aWrTPk0LhYFBe
	 dK+ZMhQHGr/2+LVKOOOimCv/ZatvVSILisfxpCG2V20U3AqAkdOHkMDFSyHVAUJdfTNZ+
	 1ME4lbiBkUmXh4Xoz/uhOiEQmnCVbmMnA+9UWyHsSGLpK9xpyTsAkIevqpnhbATB1U06D
	 4SPb5iBEUpXQD8A22zqr/spLK8OcXvz9dkXcGWcD1jwA1zUDMZbpMy16WKfLTraUBGSMb
	 EM4O2h6GRASbKMN7zHtWHzxbQ46ZnkFRKHJOEieW5MpmbYRywplp9g6TQqKYK6X5WCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yu7AxaRz;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CC69606A32D
	for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 23:03:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CC69606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yu7AxaRz
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1f1so816492a12.1
        for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 15:03:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797030217; x=1797635017; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hxndEqSNSlOkixTmarP2MQEciSrfD11EHCTV+SoBOgk=;
        b=Yu7AxaRzbUGn+Xd+wg/f/9t0kcUMFsClvw8tfwn0LKJdDJ8IJ+DOs+TmHERmd7f0tR
         QNIUAU4sxeJdvrL2n0h1P1+osmCfFZLGRUJfd0OKn3TNBMW5sZkHOn384H6dNB82OJg4
         p46wyRl76j2EgXb0HgS+8ktloY6xQ80f4YF8Okh4gXDvOCU7wsyCiHgR/OvH8qh6R1HN
         2Qk505MZrjTxX9Igi8rqA/Ex47MM99AOC/7vPgc23wLDLjCkGTYno1joIplHsgDEKSoA
         g7aBoR0yHhQ2BQwH5EOx+losSptOTWaw/y06Sr4ocCWIZJh0Ra2XaLJ1FbXiJ7/5QdAq
         ny6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797030217; x=1797635017;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hxndEqSNSlOkixTmarP2MQEciSrfD11EHCTV+SoBOgk=;
        b=kpjI8gTFbGmG5uRpwvsI1TOhYsGo/jySIHw43kla+JV+tfJ3/LtKSDEMkjtEmONols
         6IPpVlQS7ZpHnQ+eUW/qjbT0u+N0Lx0vA751ba8BK35ozaYV+4jsGklAg2DqOmQ3wWj2
         U774tIcJ5vrBiiLBRI4StcIHjMqiKEODBLXEXtj+UeqUukP8VnqXzvz4UpKR2d6wCcY6
         Rs4szlW/yqKSP85FrmHTC5tLWKqruKghgejV4hpCXJvKNYF3wPtcjDc0lmSVqbIVi0Z1
         oUF48bgv41GDNfIjfpHJpP/03AkFIIYsnmIqV/Qluj5Zv14ofKzXgUt9lzwa6UOOTyhd
         TRFA==
X-Forwarded-Encrypted: i=1; AL+hErGxpoU6244tr/mN2miZbfjCu+H7mADsYVqyYfeZPlUW1LWuuZbJcnlxckJJTUFQaKztZmPJqC9iOEaMSw==@vger.kernel.org
X-Gm-Message-State: AB4q+uES23HUdNoGJ4LhnDxof2SgOpnfCVMETc4RgLo/21E2ISosJtGN
	XxPkxfWjy5Tx7iTgaeuuWRpqmrftW+djjSRWY9GtoS0n7J2kyawgV9GB
X-Gm-Gg: AZFdTZd4WasXsv3nPfXx5fAoyMtSVLcTVeZc9jkyY3+7vjOqEQA3IevcWRtByn7GrV8
	OlNK5Qd8ArQ0R+GGex8ehnFIDQcCik+n+ZBOsj5YkO5nUdGDUmXpkOyjIzdXyaKdtFyPEAiK05x
	HlFJAiaTk2rGU4F8kNy29Ttgig/QIe7w5yq3AKfuoamnx8PdDxBgWXpwzPmMaQ2RcUlzTQ6KW2/
	MUKeeK0fYwuivqV/Jf9G6xF2VsL+wMRjJ5xf0zzScE7S9znyrrN5tfBfwwA0DmwfvPX6nWUJ+sL
	km9LG63sMvM41RF5MQnWWjO9KCnU/Cp0HREJlW7i+8SPn83fBp5bVSXx6M8rHE2Mi3CHXB0xCxr
	SNsRDb5X3rgnbZ7XNTrhVUWWArXWCZYN6r43VSRnjXPb5EYVKuagDgOZYQOrGsjJYVQ+rdyg33C
	bLM1gz8/QVeBD8aS3ceptcNkMmwcwPrYy7puBDmtWn8txRgiocFCmDeDUrxSurWl73l0h3duDXl
	iB7cpUnMxW2cmZbMSGrskP9dF4lAB+L4Gdb1Vv+8BQDjdnChw/qy5ifQs1CksEgi7jV2Xz5EgmE
	TDtaZWwT7XyRRM5XVuITJbgAkJj1eRm3G6CjF5Swr/g6wqE/0/1VK1PS1jbZQriS+X0gLYcd6HY
	=
X-Received: by 2002:a17:907:3f1c:b0:c55:c418:4c30 with SMTP id a640c23a62f3a-c55d1155e7amr295155466b.32.1797030217287;
        Fri, 11 Dec 2026 15:03:37 -0800 (PST)
Received: from lfs508-Zenbook (83-238-211-118.static.ip.netia.com.pl. [83.238.211.118])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aae8b0sm130200966b.55.2026.12.11.15.03.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 15:03:35 -0800 (PST)
From: =?UTF-8?q?=C5=81ukasz=20Sobala?= <lsobala1@gmail.com>
To: Tobias Laas <tobias.laas@posteo.de>
Cc: Laurence Oberman <loberman@redhat.com>,
	linux-block@vger.kernel.org,
	linux-ide@vger.kernel.org,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	sashiko-reviews@lists.linux.dev,
	Johnathan Chan <johnathanc@novasilicon.dev>,
	=?UTF-8?q?=C5=A0imon=20Posp=C3=ADchal?= <70sp@protonmail.com>,
	Thorsten Leemhuis <regressions@leemhuis.info>,
	Baolu Lu <baolu.lu@linux.dev>,
	Bart Van Assche <bvanassche@acm.org>,
	Lu Baolu <baolu.lu@linux.intel.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Joerg Roedel <joro@8bytes.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	David Woodhouse <dwmw2@infradead.org>,
	Will Deacon <will@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	Aigeus <info@aigeus.net>,
	regressions@lists.linux.dev,
	=?UTF-8?q?=C5=81ukasz=20Sobala?= <lsobala1@gmail.com>
Subject: Re: [PATCH v4] iommu/vt-d: Disable superpages on Haswell when integrated graphics is enabled
Date: Sat, 12 Dec 2026 00:03:17 +0100
Message-ID: <20261211230317.809355-1-lsobala1@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <52E424E0-407D-40B8-BEB7-B1EBBF504C55@posteo.de>
References: <52E424E0-407D-40B8-BEB7-B1EBBF504C55@posteo.de>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Thu, 10 Dec 2026 08:00:14 +0000, Tobias Laas wrote:
> Since booting with intel_iommu=on,sp_off avoids the problem, disable
> superpages early during boot with a PCI class fixup when a Haswell
> integrated graphics device is present

Tested on a Lenovo G50-80 (Core i3-4030U, Haswell-ULT GT2 8086:0a16,
Intel 8 Series AHCI 8086:9c03, Crucial MX500 SSD) with v7.4-rc6 plus
this patch, booted without sp_off. This is the AHCI case I reported in
https://lore.kernel.org/all/CAMmVqTEg=iT5-MqKZpr3iKepk3RZH2qAUQJjB6ihbuFLbxAJBQ@mail.gmail.com/

The quirk triggers ("pci 0000:00:02.0: DMAR: Disabling IOMMU
superpages"). There were no DMAR faults or ATA errors using the fio
reproducer (30 s, 12 GiB read at 411 MiB/s, err=0) or with a 4 GB
write in 4 MiB blocks (dd bs=4M conv=fsync). Before, large writes on
this machine caused fault reason 0x0c on 00:1f.2, ATA link resets and
ext4 corruption.

Tested-by: Łukasz Sobala <lsobala1@gmail.com>

Best,
Łukasz
