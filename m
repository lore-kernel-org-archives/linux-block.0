Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.63.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797933045;
	b=xQpdJxHUt9UfgYYXf7aWEH5oHPbR7xlXgmjkum/BIaNn+iH42YGkTTEEQMX3qmpVMlZK
	 5myxldbbgIWql68EapH4HJiaqClmFreBJ9+lbjjnk8ADuCN6QnyhQlaKheTfle9G7kUm/
	 sRotgEo1EWw2IIpEKBZnDyRccQ/lSNIPiJ9suAJwxL92G+6sU6XV/MJ8E78GMa0IAVO1F
	 dzOOTeQbiqebBWOlKU/BhgdgLa8KWCz3tlkqYBZt2XiTjfQ41ue/nH7ZyIHdj1sv8u+T6
	 FClBK1Qsj5YuEEgF8okZz7o6irXanrzvxtfe6UfGtDI1WHtg4nAiy4Pjx6KS6/ZCItA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797933045;
	h=DMARC-Filter:Received:DKIM-Signature:Received:X-Virus-Scanned:
	 X-Spam-Flag:X-Spam-Score:X-Spam-Level:X-Spam-Status:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-Rspamd-Queue-Id:
	 X-Rspamd-Server:X-Rspamd-Action:X-NC-CID;
	bh=N4HsyKko5Jg9kqBAuxR9TJBmnY2qlfi1wvOHpalpdDM=;
	b=CE/piKc5gytz6BzUXfyf6vW9umF0qZboRhaIo4dyQuUbi7qFTAh3jUquq8d6nNOysPzY
	 z5kOlIQ+wu7kaHntRsqU/0/feEzyW30VGZnxvNAHcDWfsc40utiV7m0OLCy5ICPrErsYH
	 1IDlqXQVxAvqPeKO5JGwe4Gk1oEHn6KYg/LbqN+tTFdMOWaWv71TG5vhz41UqDDJke89g
	 3Mjh83WITDe7XCQD7zIccmR2v9JSJAFTle1AieR8t90+z3a2nJNDXc2XgcUlPaXNaua5o
	 KdNCOQGqD5yR1Fy2PzbNH7cNa+A1h+6AYcFlK3IgF5n7ihuqz6UdMH1ARG7xHvDdUmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=RUKwvORy;
	arc=none smtp.remote-ip=188.68.63.102
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [188.68.63.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAE32606A333;
	Tue, 22 Dec 2026 09:50:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAE32606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=RUKwvORy
Received: from mors-relay-2502.netcup.net (localhost [127.0.0.1])
	by mors-relay-2502.netcup.net (Postfix) with ESMTPS id 4jtr2n34Nmz668q;
	Tue, 22 Dec 2026 10:50:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1797933009;
	bh=RXmHuRhqOxev0qyGzm+m7Bd20H2O3em76SSqiIuUmGk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=RUKwvORyumP8HWpJ1Om8G9arajth+9pDizIJUo20iptoVuS1/6m1UixCXnn+9RuYj
	 HBlHAbF3M7PRvfii84y49F37y2G0Gg6HhwkbMGKuU1gtSgZ6DdCjrEGi/K3L8x55hL
	 JxbKWio+83K1xFlje4Ynt9i/KKGAEyOG0vqa/+okLEiXzM8GNZoCP8mT/kiLnHEb2D
	 N2zonNCqPtb61EE4cZbS87YJokOMFxV9T16AN3+5g+SBpNTn+k4CxK+YMJPgdVepj1
	 1qt+HdT09WD4C5oioQwyuQOrX6ZYGc3l6FA87ASclsRDhgiBSjJ8FzC95IZiGjqmbP
	 CWs54/xyBzTbA==
Received: from policy01-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-2502.netcup.net (Postfix) with ESMTPS id 4jtr2n20lxz4xfY;
	Tue, 22 Dec 2026 10:50:09 +0100 (CET)
X-Virus-Scanned: Debian amavisd-new at policy01-mors.netcup.net
X-Spam-Flag: NO
X-Spam-Score: -2.901
X-Spam-Level: 
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy01-mors.netcup.net (Postfix) with ESMTPS id 4jtr2m0Zlxz8vMD;
	Tue, 22 Dec 2026 10:50:08 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id DFB555FA4D;
	Tue, 22 Dec 2026 10:50:02 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <6e302242-2e29-4dcf-8a87-871ac45c8138@leemhuis.info>
Date: Tue, 22 Dec 2026 10:50:02 +0100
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
Subject: Re: [BUG] blk_update_request: NULL integrity complete_fn on loop via
 dm-crypt integrity:none
To: Yu Junzhe <junzheyu1@gmail.com>, Jens Axboe <axboe@kernel.dk>,
 Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>,
 Mikulas Patocka <mpatocka@redhat.com>,
 Benjamin Marzinski <bmarzins@redhat.com>
Cc: linux-block@vger.kernel.org, dm-devel@lists.linux.dev,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 regressions@lists.linux.dev
References: <785ea6f1-e016-4bb8-95f6-acd7961f0769@leemhuis.info>
 <20261208042624.439-1-junzheyu1@gmail.com>
From: Thorsten Leemhuis <regressions@leemhuis.info>
Content-Language: de-DE, en-US
In-Reply-To: <20261208042624.439-1-junzheyu1@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-PPP-Message-ID: <179793300355.2412394.3828723530002655554@mxe9fb.netcup.net>
X-Rspamd-Queue-Id: DFB555FA4D
X-Rspamd-Server: rspamd-worker-8403
X-Rspamd-Action: no action
X-NC-CID: Dwe3/2We5sDGkrE9e6cY7PkoHNeBkopQkSs5i4FFdvfL5jyjxwI=

On 08.12.26 05:26, Yu Junzhe wrote:
> 
> This is not a regression introduced during 6.6.y, so a bisect inside
> that branch would not find an introducing commit. The same reproducer
> also crashes 6.1.193, 5.15.226, and 5.10.275. I agree the 5.x branches
> are EOL.
> 
> The faulting source is already in the v6.6 tag. block/blk-mq.c calls
> req->q->integrity.profile->complete_fn() for a successful REQ_INTEGRITY
> read and does not test the profile pointer. drivers/md/dm-crypt.c
> sets on_disk_tag_size from integrity:<bytes>:none and
> dm_crypt_integrity_io_alloc() calls bio_integrity_alloc() whenever that
> field is non-zero. crypt_integrity_ctr(), which requires an underlying
> integrity profile, runs only for AEAD or an integrity IV, so "none" on
> a loop device never takes it. Loop does not register a profile.
> 
> What makes 6.12 and later not crash is mainline, not a 6.6 stable
> commit:

Given the silence here it seems nobody that has seen this really cares
enough about that problem in the old series. So you likely need to send
backports yourself to get this fixed there (and then need to handle
problems in case those backports cause some for other people). But it's
likely better to update to a more recent series.

Ciao, Thorsten

> 6a6c56130aaa ("dm-crypt: support for per-sector NVMe metadata", v6.11)
> attaches the integrity payload only when tuple_size is non-zero.
> integrity:N:none stores the size in used_tag_size and leaves tuple_size
> at 0 unless crypt_integrity_ctr() copies it from an underlying profile.
> A loop queue has none, so the read is no longer tagged REQ_INTEGRITY.
> 
> e9f5f44ad372 ("block: remove the blk_integrity_profile structure",
> v6.11) removes the complete_fn pointer this oops dereferences.
> 
> 6.6 and 6.1 still have the original NULL dereference. I did not bisect
> 6.6.y because that call and the integrity:none path are present at v6.6.
> 
> Thanks,
> Yu Junzhe

