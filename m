Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798173754;
	b=Zsuar9ZWdPPm9vxgCeaahebZanZV16r/VXIdVESg/c426mtuqK2y1REhUdrsYN7iXqtB
	 PSSwiG+6ixG8un6ziupazKgVnz2bMghU8HMSu/UDnUbh9055cZCx7+Fe9SxX8QH5Gtvcs
	 NS+zoSUxAWiJX6qKCLowAwib4eS6NEJkIxt071fAnSzJgcKurVVAyucVBD/4TRruuH/f+
	 1B9EgqAAwfS0trqaIQ8RT4uz92fj2hwHC+bnAmlllJP3ywZeCoeM5EGMI/jf0Z3sMYNlO
	 F/BLPJrOdpQstgAaAQCA4NJqzBK4riIXPCFr8oMcmh4lakVj49tFCYTVGxiR9qTOa/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798173754;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=lU7kKXCi/BrGY2Pob3eFntG4u+lOXKX48WHygXoRyBc=;
	b=pDQf7okHBJXO5D1zKYpi1d/0N/Pb2/W6qyq8b7KCNPWAvOUJUzs236JjQfUKOzmE2dw0
	 /0o4It1Iw02RNKLtGuQmZmIzJ8jkVbvywXKmsKT+T6iXJpoEm5Gqe+LxOd3n2fqq3y300
	 ZGKUiwBqh6NQKuXEzZbRMbnLTN2wpt737dDPmU89eNz4I4e07Nyt7XLnkuBK1RiySEGg/
	 Bpbp6VIq+kiFs33qFAWkM58e6q4kP26ekhPj8fu6UbIPTyilplAjTSVQ25YaKdTY8h2yI
	 sPXgN1IGdekNx8zjLGyI2SPhimAGSER6qCK4cUFemRpP93LK1dLW8Wj/CVjBYstX9+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=OiyjEMFQ;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A324606A336
	for <linux-block@vger.kernel.org>; Fri, 25 Dec 2026 04:42:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A324606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=OiyjEMFQ
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso28764845e9.0
        for <linux-block@vger.kernel.org>; Thu, 24 Dec 2026 20:42:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798173752; x=1798778552; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lU7kKXCi/BrGY2Pob3eFntG4u+lOXKX48WHygXoRyBc=;
        b=OiyjEMFQxqpl0v8r6FQeuNZBvk3794FmzTFPLBxAxibmAYtyvtiPoapuRTnMk5IRmn
         TtIEIuM/3djGdLQuAYmWulMCRcugG1J15Z4t04FcztLEY4bymAwsFgUjsC6EKGmXgvQ2
         3dAirAo+3TdAsl3EVTIazaVmyTnFqPv0utDOZU/GqpCHnRFQW5egILvwbJpk/shW8Btl
         3hkhVfF4vqSmgoxOS58qvyTCKhXtP+lVbdl28ZMzHFAYRJOaC4jVjcuD1/rnOFbzKaia
         XcFjR3gZsHWg+dUln8W1YVXi9oyh1n6ZqTWqrRK94QZxypvjGRE42VfkDfDVbFyh3Pc1
         fzQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798173752; x=1798778552;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lU7kKXCi/BrGY2Pob3eFntG4u+lOXKX48WHygXoRyBc=;
        b=Q7A4kea1UtcCm3WArv/b+h/7I1X+RR89WAhALv4PYiGcVYR4YZz8HqIQvGCVyEf4oM
         ldmdZmLEnPIpolCNpVR/mXQFRgakgOrmgZ5R0bQRByKfHrTNt04w9PUjpspa7xKtjMS3
         9qJ8sXLv/Wd0ZMu6EWu1R5PNU76F0JyN3C9a+WxmpylHWa0vX5BLtXeSwyIDnaBtkPsv
         2slA8mpacEBb44juFEfAAOKioPgmXSnw/LZzTFL0UVvu6mK/aLObmHdEZo0JNH2z8ZXg
         9t51raRar/CqrJNUg9dPWhyhaH3eu8q4OCYkasc4vbluANbhO+tlyUvCJ3/OnS3sH7tW
         gd9A==
X-Forwarded-Encrypted: i=1; AL+hErEii+PPtEfE77VQmkZ9JL2VZf9Um/bMxjLU+zffOsEWPRo/T0vFOkvRDF4VUhFqlHf1+F61xzwnMmjcpA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHgZ8+2EQyYSy2dLaDuX8FrNARiRm+dxv63UJjlpGdwnBaA7zyG
	o/SCCGztdhREu2PI5wm0dJHW7mB/f5E4Za3LhfcWiKgWwyilgdZYviHcCNcKf3+4Tyc=
X-Gm-Gg: AZFdTZeOPDL4wpPwIHaGJidFZlRUpejHsPr4B/fpd/tg+LqUVUOMqhJWlcf9JrJbJtj
	kgjMpWmc7OjDyqgM0oP0Ti07b/Q5EXHFksZX1B9fpGMjNWN5okt6tNfN4opfnYWgefKqJmCWdVa
	3b86A1jECUIqUh+aIw1d5kFQHYlXXwAX4SoP42VkGC7reabx7tCQwct7awq0oQS8xT1r9LZnkSr
	0AvuZsY9JzB9wFyoSn0/5vDHh424N10uYsZRRyfEgRWQyuxRR1CY61pgbsJOcWOfx8oVwU9M6Tq
	/yxzPl12lOTHen8PFmrCUltXP5jFYk6G/1RI3m6nGNjprUTrYiO2jBVMgLh1Cly2Q26hS3qOCFR
	NzpO5gcJBPlhLpo1hTx0cxL2ZcGsORWfZvD/8F9hG7q6+Y8Cpk4P5uovvc+HXZF7AeXQEpTw75b
	T0Xua9jd4+M6V+A0/FPjShi9iaxqG9zqU52zUL72rntLNmFIdipdlwI+q2ZkPkeaxIaQ3qCAaPN
	QOHKB+qcjzS84rchrZG1XPxEyuJqhqmfwVLDRAH8uJ1IlSUAVSgcGU0CWOebw7WQl/O0t33MvDP
	lKertSkGoXYSH5vEJMLkc2ceuVzCPH6se++Z17G4dq2LhIhU16sSpNglb/9EwtNF8OBaentMeh5
	sy6vl2oAPogCYUo71IVe9nLWJ5pkXA43BcYkYg+aOoAe8pyh0Qd8zhw==
X-Received: by 2002:a7b:cb16:0:b0:4bd:c62f:a9be with SMTP id 5b1f17b1804b1-4bdccf560f6mr170819315e9.9.1798173752031;
        Thu, 24 Dec 2026 20:42:32 -0800 (PST)
Received: from [192.168.1.5] ([112.22.227.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm26672454a91.8.2026.12.24.20.42.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 20:42:31 -0800 (PST)
Message-ID: <fdc11932-3180-457c-8347-27427bef463a@clyso.com>
Date: Fri, 25 Dec 2026 05:42:25 +0100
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
Subject: Re: [PATCH v4 3/3] rbd: add "full-force" unmap option
To: Daolong Zhang <dlzhangak@isoftstone.com>,
 Alex Markuze <amarkuze@redhat.com>, Ilya Dryomov <idryomov@gmail.com>,
 Jens Axboe <axboe@kernel.dk>
Cc: Dongsheng Yang <dongsheng.yang@linux.dev>,
 Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org,
 linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261224013158.3127796-1-dlzhangak@isoftstone.com>
 <1798075922.6B2C760F.000.4jvrv44P9Lz4894@fangwg01>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <1798075922.6B2C760F.000.4jvrv44P9Lz4894@fangwg01>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Daolong,

Thanks for v4. I applied it to current testing (44e42d117715) and ran all of
my v3 tests again with a KASAN + lockdep kernel. They still pass. I also
tried some new cases and found the problems below. There is one more in my
reply to patch 2.

 > +	if (full_force)
 > +		rbd_dev_abort(rbd_dev);
 > +
 >  	if (force) {

1) "full-force" can still hang here, in blk_mq_freeze_queue(), because of
other mappings. All devices queue their I/O work on the shared rbd_wq. When
the cluster is gone and a sibling device is trying to take its exclusive
lock, rbd_try_acquire_lock() holds lock_rwsem for write, and every write to
that sibling blocks a worker. Once these use up rbd_wq on a CPU, the queued
requests of the device being removed never run, so they never see
RBD_DEV_FLAG_ABORTING.

I reproduced it with two siblings mapped with queue_depth=1024, 4k random
writes to both from one CPU, and one write to device A from the same CPU.
"<A> full-force" was still stuck after 60s with 1028 blocked workers, and
returned only after I did "full-force" on the siblings too (2 of 2 runs):

   blk_mq_freeze_queue_wait
   do_rbd_remove

With a workqueue per mapped device, shared with its parent images, in place
of rbd_wq, "<A> full-force" returned in 0.2s in the same test.

 > +		and monitor requests for the device, allowing unconditional
 > +		unmapping even when the cluster is permanently inaccessible

2) This is not true for a device whose "rbd map" has not finished. If the
cluster goes away before the partition scan in device_add_disk(), /dev/rbd0
and the sysfs device already exist, but the device is not on rbd_dev_list
yet. "0 full-force" then fails with ENOENT and "rbd map" stays in D state. I
tested this with a delay added before device_add_disk(). I am fine with only
correcting the text for this one.

 > +		unless mapped with "noshare".  Mapping the image again on the
 > +		same host without "noshare" will likewise cause krbd to
 > +		blocklist its own shared client, failing the new map with
 > +		ESHUTDOWN and taking down sibling mappings on that client.

3) What matters is how the images were mapped before "full-force", not how
the image is mapped again. With A removed by "full-force" on a healthy
cluster:

   - no other mapping on the client: mapping A again without "noshare" works,
     because the old client is gone;
   - B on the same client, A mapped again without "noshare": the map fails
     with ESHUTDOWN and writes to B fail with EIO;
   - B on the same client, A mapped again with "noshare": the map works, but
     the old client is blocklisted and writes to B still fail with EIO.

So the text should not suggest that "noshare" on the new map protects the
siblings.

 > +    during teardown now returns -EINPROGRESS instead of -ENOENT.

4) A plain remove gets -EBUSY if the device is still held open at that
point. Also, "<id> forceXYZ" was accepted as "force" before and now fails
with -EINVAL. That is better, but please mention both in the changelog.

Thanks,
Xiubo
