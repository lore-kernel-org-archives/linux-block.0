Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=219.143.121.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797901135;
	b=svddLggLrS63h66vJo5sb3p/Ok4jFFsvAkP62Abp4PuBAfp78xIDBAsbMkZykiSmZgdb
	 KFasvjwc0+DewMrsW8qox+BZHClMYpMHcq3hTA/zf8huINRbsG42G2cdvDCm8qzTDZziB
	 ymVxiWuQKD9Ct70wHle78VOyit2Vb42lG3w+MpwcBkFyYb1eTBGqntP/mN5t1ghbRqPBs
	 /uS6GGHTiQDHLkjcIGORoGjOZYoY6xl9OLl5dtf1yzN/iV5T6LjIyFeNX4d9jZms7moza
	 GypqmSXxDlOrLY+ZDQyO6mUc1dN4LO2nwCUdfyd6mQB6gEGbzPug2Z4xWMVXfjOHvjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797901135;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-FangMail-Miltered:X-FangMail-Envelope:
	 X-FangMail-Bounce-Flag:X-FangMail-Outinfo:X-CLEAN:Message-Id:
	 X-Fangmail-Anti-Spam-Filtered:X-Fangmail-MID-QID;
	bh=WkUsLpVjDmNWiiWP/ZOr9JRl+FYS7E7uOBrXsW8Bmus=;
	b=yA5vPwnPrJhpMdlX4dTeCPAKr/PZHNVCk+889zqcDnaD2ZNBcdlIPL+21WNpvsSfLKYV
	 IaKAjCgmGpM6T0yLqK5gehxMAdimG1aPjg9EOw9PRKcaC961s8QbzhDzDp1CBB9RJimlh
	 fx5vkbdzaCrpMi20XAWYlx4VCtV8DxOIE+xSi7vvRRoeGFOYNq9afQxd3OffzYvc211il
	 CFTqbbuO54b6GoH5J3+2IxCv8R1BeJtreWVgdTrpVA4FBlkU/cN82rfe+MuYP03Bcaso7
	 ge9PUaGj2IDpCoCeKQ1GfjfepnnVjHsIIJ6xx5Ks8yzNh++z7WIW+Sif1jnN4yGIIEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=isoftstone.com;
	spf=pass smtp.mailfrom=isoftstone.com;
	arc=none smtp.remote-ip=219.143.121.9
Received: from spam.isoftstone.com (smg.isoftstone.com [219.143.121.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A213606A336;
	Tue, 22 Dec 2026 00:58:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A213606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=isoftstone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=isoftstone.com
Received: from ldzh.. (unknown [221.226.109.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: dlzhangak@isoftstone.com)
	by spam.isoftstone.com (FangMail) with ESMTPSA id 4jtcFj0YZwzcgn;
	Tue, 22 Dec 2026 08:58:49 +0800 (CST)
From: Daolong Zhang <dlzhangak@isoftstone.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Daolong Zhang <dlzhangak@isoftstone.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Ilya Dryomov <idryomov@gmail.com>,
	Jens Axboe <axboe@kernel.dk>,
	Dongsheng Yang <dongsheng.yang@linux.dev>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] rbd: add "full-force" unmap option
Date: Tue, 22 Dec 2026 08:58:41 +0800
X-Mailer: git-send-email 2.48.1
In-Reply-To: <1797837168.6B28D16F.003.4jt8bh533Vz4SGk86@fangwg02>
References: <1797616882.6B2574F1.002.4jrb7Q5zzhzc68@fangwg01> <1797816723.6B288190.00F.4jt12T1CB8z76J1@fangwg01> <1797837168.6B28D16F.003.4jt8bh533Vz4SGk86@fangwg02>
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
X-TLS: YES
X-ENVELOPE-SENDER: dlzhangak@isoftstone.com
X-SOURCE-IP: 221.226.109.28 unknown Tue, 22 Dec 2026 08:58:49 +0800
X-FangMail-Miltered: at fangwg01 with ID 6B29CB43.002 by FangMail milter!
X-FangMail-Envelope: 1797901129/4jtcFj0YZwzcgn/6B29CB43.002/221.226.109.28/[221.226.109.28]/ldzh../<dlzhangak@isoftstone.com>
X-FangMail-Bounce-Flag: 1797901129.6B29CB43.002
X-FangMail-Outinfo: 1797901129/6B29CB43.002/4jtcFj0YZwzcgn/dlzhangak@isoftstone.com/1
X-CLEAN: YES
Message-Id: <1797901129.6B29CB43.002.4jtcFj0YZwzcgn@fangwg01>
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B29CB43.002/4jtcFj0YZwzcgn

Hi Xiubo,

Thank you very much for testing v2 so thoroughly and for the detailed
feedback!

> rbd_unlock() no longer releases the header lock, and
> __rbd_unregister_watch() only cancels the watch on the client side. So
> after "full-force" the exclusive lock stays on the image, held by the
> address of the shared ceph_client, and this also happens when the
> cluster is healthy. [...]
> Is this intended when the cluster is reachable? If it is, the ABI text
> needs to say that "full-force" leaves the image locked and that the next
> lock owner will blocklist the whole client, including the other devices
> mapped through it.

Yes, this is intentional for two reasons:
1. Once rbd_dev_abort() abandons in-flight writes, those write packets
   may still be in flight on the network/OSD.  Releasing the exclusive
   lock cleanly afterwards would allow the next lock owner to race with
   unfenced stale writes, so leaving the lock held to force blocklisting
   is required for data safety.
2. Even when the cluster appears reachable, a single PG/primary OSD can
   be stuck, so skipping network unlock/unwatch ensures "full-force"
   never blocks during teardown.

The previous changelog wording ("without affecting other devices sharing
the same rbd_client") was indeed misleading -- only the local request
abort itself is scoped to the target device.  In v3 I have updated both
the commit message and Documentation/ABI/testing/sysfs-bus-rbd to
explicitly state that "full-force" leaves any held exclusive lock and
watch on the OSD and that the next lock owner will blocklist the client
address (affecting sibling mappings on the same ceph_client unless
mapped with "noshare").

I have also addressed all your other points in v3:
- Rebased onto current ceph-client/testing (52117d176e39) with
  sparse_read_overflows().
- Restored the existing blk_mq_freeze_queue()/blk_mq_unfreeze_queue()
  around blk_mark_disk_dead() in do_rbd_remove() so plain "force" is
  untouched.
- Split the series into 3 patches: (1) the standalone ceph_osdc_unwatch()
  allocation-failure fix, (2) the libceph abort context API, and (3) the
  rbd "full-force" option.

Sending v3 shortly.

Best regards,
Daolong
