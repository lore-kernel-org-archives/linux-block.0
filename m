Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797248351;
	b=0oHGM6RYKFoEZ5ocg6b93AQUuKfCJAou1GiARBMNltfBJFjYRkxS900V69AuLoKpHDQF
	 HKmaVM3QXk9M/1de8+8Sm/eoFVWL9bhRZmbMuiULQnuKqViJuddrH+KLovwh2x9dEPXJf
	 XJJm10FGqR7772aMylS1XmqJS3FIP0hzM3b68BayJeciJ/gJIhxh1Ku+htM2XwG3E7HZs
	 sGuC9wR3ePbyaR0xSDIb7trXdLQ7CGCQl11vWh2/WWlQ8VCiHx2gFEGF4olKVcaB8vm5S
	 hJIg9b/CxhsOEsSnLqSkcvdoTDq9zx2nuqGUcmgFFdiEcW6QJNKRx51giEvzSDvqU6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248351;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=p34euMJJ2Vy6lneWIZH0trk45wQvX7sBjVbPIEJu8hc=;
	b=aOzJ/icgV2G752c5+legtWBemeuVr2hNVM3h1om/4qyguz3z0I+2pKJ7As06hEJd78nL
	 S6sL1wtvxcb8udDfyMiTVjdb8tRmDmEnVSZkMkLwiF+jFCmHT+1i1Kqs0bNkm83VdxY9f
	 DKqLh3EUyWhXw5Y1iF7MyRDmdRPw0J1sLjcwQjDmxBUPuUAqaDDNHntEEy+wN6vzRDRhI
	 Dn+IJQbVeYe/aIjl6PX7d9vc6kVC7Z9vU8Vl51y5ZmaHRv/ckxHt9/FMHaccS2M6/8/RB
	 6q/6GW14PvY+2xM9L5Vd1yEXW1HdGY44ihNF4hL9Wp65EfFqQnIQoprUwrVDt2x/W4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ROK+gZ+f;
	arc=none smtp.remote-ip=91.218.175.53
Received: from mta0.migadu.com (out-53.mta0.migadu.com [91.218.175.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29C94606A31D
	for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 11:39:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29C94606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ROK+gZ+f
X-Envelope-To: linux-block@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ZFRAnDJVKDodbcblVtVA7LpIhWgS/59LsRA3PMcxO/o=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797248348; v=1; x=1797853148;
 b=ROK+gZ+fcMQe+V3hq9126kP2+ygdUjGApiPPaBP1n2/lkuwTudUkAV4j4CEpZ65OfBzUIU59
 yXffhMw3wGVcTIdhPSv8WWjUsB+ZL0PR8gQX83QxUHPVuoZE1xED0mOkyaeCIO1K02HL8xat2uV
 +uxj0K9ktKtu9/fOdeZ19a5I=
X-Envelope-To: linux-block@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 212d90d43deacc39;
	Mon, 14 Dec 2026 11:39:08 +0000
X-Mizu-Trace-ID: 212d90d43deacc39
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
To: Jens Axboe <axboe@kernel.dk>
Cc: Qiliang Yuan <qiliang.yuan@linux.dev>,
	linux-block@vger.kernel.org
Subject: Re: [PATCH] block: keep bio slab caches after their last bio_set exits
Date: Mon, 14 Dec 2026 06:39:03 -0500
Message-ID: <20261214113903.704686-1-qiliang.yuan@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214-feat-bio-slab-keep-v1-1-5d257a3c8753@linux.dev>
References: <20261214-feat-bio-slab-keep-v1-1-5d257a3c8753@linux.dev>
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

On Mon, Dec 14, 2026 at 06:28:49AM -0500, Qiliang Yuan wrote:
> bio_find_or_create_slab() shares one slab cache among all bio_sets with
> the same bio size, and bio_put_slab() destroys the cache once the last
> of them exits. dm sizes the front pad of its bio_sets from the per-bio
> data of the targets in a table, so creating and removing a dm-delay or
> snapshot device usually creates and destroys a bio slab cache of its
> own.

md hits the same path. Stopping an array queues mddev_delayed_delete()
on md_misc_wq, which exits the md bio_sets and destroys their bio slab
cache. md_alloc() flushes md_misc_wq to wait for any previous instance
of the device, so creating an array right after stopping one waits for
that teardown.

Tracing 20 create and stop cycles of a two-disk raid1 on null_blk on
the same VM, ten of them back to back, with the ranges taken from
bpftrace log2 histograms:

                                   before (ms)    after (ms)
  mddev_delayed_delete()           16-64          0.03-0.13
  md_alloc() right after a stop    16-32          0.5-1

Thanks,
Qiliang
