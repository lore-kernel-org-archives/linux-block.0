Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796703990;
	b=EqX6Of+xUpzVhSEhpAOSYN2LjmoiMTs8cMaWIgxYod3Ng8qZeuWHDwVShbZIttRM994O
	 hKlDTLNYLfT1TnyD7b6mv+jJ8tK3HBOVN5zDuY5b/deqY3JQSpo8THKL/rWo2eWu1sQy0
	 //1+PFZTHetz+IqP64nMHZd0R5KVlTzXDtvi11klv/DAMkNE9dvxR3lceXVf/gH339Gyn
	 Rps/npSxoYhwswWNt2CquIemT6gm1kIykiR8HKNnx96cDePESlFCh+2HM1t495hqW6GiH
	 ma19Km3CqLod+C0nRSQglBXDYrnR0h3LmqS6PVDxcXVD7TofmCq1EME67AhUXlkHOCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796703990;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QeyjJ5InnHKb5NoNSPNkBJ/BITzJtRq51inkIimbxAg=;
	b=uU0TGW+07q4PIxUbmAKouAsN2Vpl49miDj58lHLYiqSu4Bgcly2yWgXf74SfT4agCDU+
	 p9Tbf39MeJXrvBhmUTdgoXZOOUGiR++0hotRcHcOuBCpWTMjDz6QM1lV5oAdLMOZPJC70
	 7socKkZz6PSM/x5mICnYMfjHUHtyju+23rDtl1a+oz1mIspxtPslbntsxYuv6s34iGqeB
	 LXfYLnzHPfTCYV8AUhSJAALjqh240cmrWX0nFV1+yVV9BK0wBIWVhzLOFp80WYbEyo7hl
	 uSqZh+NBegFVp2Ot10ZOo8Lq0nTJZPsaHBsQUxqdIuWAqNt0SluKvAvpPEG4x0ViBsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ufNo7JMb;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB076606A32F
	for <linux-block@vger.kernel.org>; Tue,  8 Dec 2026 04:26:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB076606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ufNo7JMb
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2ed3df47bc7so13282225ad.0
        for <linux-block@vger.kernel.org>; Mon, 07 Dec 2026 20:26:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796703989; x=1797308789; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QeyjJ5InnHKb5NoNSPNkBJ/BITzJtRq51inkIimbxAg=;
        b=ufNo7JMbTBRl5bouBEIViTIIup+sOqoYpAiG9magMx8DCrBWzl6GX6z61NZ58+QXCr
         vojp83vECO9slRMznOYxK00LC8nJaf4TCyWFtr1rHUCS2kZQvU4ZY1JgAY//Nt+HyEJg
         GBEKOwVufmYUYv6oKOkYW07Fs49O6grPu9Yex+BaAffZJFWk677YCmDxVvlt46nwj+82
         ZLw4hmIHeMs19CpyXgWQQSEYhfGds6hhNyGvNW3ROCod9R/CbOpAdSvEUHzH0mQ4oyoe
         v/gff9oXjrsJCpm/Gkqq9T6H3UVmUH422CtPbcHQ1f69hReyVHsdH/cQlD/mofRuAnqG
         Ff1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796703989; x=1797308789;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QeyjJ5InnHKb5NoNSPNkBJ/BITzJtRq51inkIimbxAg=;
        b=pXlMd05xlJpPyiaDppXnrgtvkKblIbnQ40E1osvwAvpV9JDj8soyNBZAcIG7nKtUA1
         5m47/FAtQVO+UMDM/2sndo53hXkC8+/LDd3YbehwdwdVTHWBOjZbmAPNRLn8K8hS9/f9
         1BqGE0Qm6ABuLvDjXgkYChf3KAkfM6hR+N5v/JVpCLTvRae1YNtsTeHBxfmhb/sUh/tP
         q8TH/S4ujJqYJidvEeJxT3GxuQ4T8pohirk6VceICEVl6KP+SoY4TP1vvFw9rRiIgPlX
         Gc08Ygmikuo9SFa61opGib00m8c5GKr1he78yMrmvt+9qovgXmWYrJVps3Bva4d87N8D
         oo/A==
X-Gm-Message-State: AB4q+uG1iaQhBByBjCieakqNNo319reGZsuxhbAUAT6CPWVyHIxeTzxA
	jxSYjQPmr7DqJZcDYrbU2kPgymKSv5TaF2L2g8TpJWeqIvjMt5ZxVfrN+cWcILcA
X-Gm-Gg: AZFdTZcps0mNBeM5Q4CVpAq5I7h/JzM5yrj3qL9J0866cq2Vh8T2Pxks6X6wWKb0MOk
	i2WL8XddjDgyJc75VHAXW6SeizEpQijOg+ktcYOSpZUAe+MqKGyZKRdJAkpITfwLCW6xrZQ6ppm
	uc1AHoL5wtKKVub/U3t/AS5rCpkrKlm330HUCkoIjuyaNXh8hjgy4Tw/r54BE57Mj8TFJRIhdKJ
	53OtEkO7VCFFfBZVnKRV0q6BorYvDoHxdKkRRYY5CKwfuFZ4yzrOK9oPLAJ42vW2rLR8QZpereb
	xgtT9K6bmp8GluXADUvDno2hQin1H3+Phd0GQ0NbcYq6ZJQBH6s8s3PJjq2adPAjp7U4nasWeBA
	h5I1OpPrf012vAl9I7LmNMhu37ZhnsC5WemlZaTBtXh6Ie0v5QIiuzZdjMFSX+r9piFlIlmYT5X
	Zeuy4f3VL7uNJJLOl33Im9nZ+uySKLqyNKe2K9k070qYw/l3nYNjPtpYnSBLGncdRAZtFXykbUg
	5aB6CIAXwyhyDx0qOx72Ilfyf5a89ov1MqKjr7L9v/S05jB1l+pEQFmKySfg6ZzQWs9t1ldtYw4
	uxWccP+4Fy5ybxn1+x0FJ/b6Hv+l6jnsvZW9b5+t5sdFNLtFgA==
X-Received: by 2002:a17:903:1b06:b0:2f0:3cbf:743d with SMTP id d9443c01a7336-2f1e8457076mr157082775ad.4.1796703988994;
        Mon, 07 Dec 2026 20:26:28 -0800 (PST)
Received: from security.datascience.hku.hk ([175.159.181.20])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784da99sm59883535ad.11.2026.12.07.20.26.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 20:26:28 -0800 (PST)
From: Yu Junzhe <junzheyu1@gmail.com>
To: Thorsten Leemhuis <regressions@leemhuis.info>,
	Jens Axboe <axboe@kernel.dk>,
	Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: linux-block@vger.kernel.org,
	dm-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [BUG] blk_update_request: NULL integrity complete_fn on loop via dm-crypt integrity:none
Date: Tue,  8 Dec 2026 04:26:24 +0000
Message-ID: <20261208042624.439-1-junzheyu1@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <785ea6f1-e016-4bb8-95f6-acd7961f0769@leemhuis.info>
References: <785ea6f1-e016-4bb8-95f6-acd7961f0769@leemhuis.info>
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

Hello Thorsten,

This is not a regression introduced during 6.6.y, so a bisect inside
that branch would not find an introducing commit. The same reproducer
also crashes 6.1.193, 5.15.226, and 5.10.275. I agree the 5.x branches
are EOL.

The faulting source is already in the v6.6 tag. block/blk-mq.c calls
req->q->integrity.profile->complete_fn() for a successful REQ_INTEGRITY
read and does not test the profile pointer. drivers/md/dm-crypt.c
sets on_disk_tag_size from integrity:<bytes>:none and
dm_crypt_integrity_io_alloc() calls bio_integrity_alloc() whenever that
field is non-zero. crypt_integrity_ctr(), which requires an underlying
integrity profile, runs only for AEAD or an integrity IV, so "none" on
a loop device never takes it. Loop does not register a profile.

What makes 6.12 and later not crash is mainline, not a 6.6 stable
commit:

6a6c56130aaa ("dm-crypt: support for per-sector NVMe metadata", v6.11)
attaches the integrity payload only when tuple_size is non-zero.
integrity:N:none stores the size in used_tag_size and leaves tuple_size
at 0 unless crypt_integrity_ctr() copies it from an underlying profile.
A loop queue has none, so the read is no longer tagged REQ_INTEGRITY.

e9f5f44ad372 ("block: remove the blk_integrity_profile structure",
v6.11) removes the complete_fn pointer this oops dereferences.

6.6 and 6.1 still have the original NULL dereference. I did not bisect
6.6.y because that call and the integrity:none path are present at v6.6.

Thanks,
Yu Junzhe
