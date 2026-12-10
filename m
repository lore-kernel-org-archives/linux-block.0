Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890436;
	b=1G8AfXz1cDdteFRWa4pqE6/Tbh5Z24dZxyqI+tCpmBsaOKMwSwQSrcXxaHAi5cHwa/Xg
	 TLHim+Z36gN71SEIkFONCvJ6AVR/lz2B59vWFpG1AI7GlcFN4FtxF/lz6hK1tQVPe0EoP
	 dHJ9jsOQkUUGS6FjY6gnRxeUObNWvw9wTpxJR9LF4sWUhUGxrlaP1kyxIB5S6Z5IVbL54
	 yXMrc1fpe5EzUWDVWTlqIkrvjOf+mbJJQKehvRFYzUCEt20DvuN0vL+KdyR4OR+jGo0MP
	 3MTyTZN5AkENuFg+gAKTJ6v+8XOLDdWOzTK6JYaqhnXUkTwsV6bn8BRhIpu5RX4LAqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890436;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=hFZZeUocXFzBieY80Hqih+L9B0S6zDv2/a4Q3DWqqWI=;
	b=z5GhjXaw3ZsmHnOisj4z33P9GvxPSJ0gssBFnLwMIB3dWw1qrkBIi+GrWvXPvjsp+C01
	 X52iypnGYXxz0HYphJU/BCbjexcN1Cg9yS2umSb+0IeQttH0j+/gdMxmKWE0Mpn4vCLQn
	 0JSou8cZRHGol4ZSLxR8I0JH1YAhocqWW5STf1cKFB1ARgi4/QAJtSJKCQXWm/jApb8Wq
	 4HlUNYF3BB/IcHeEhg9wRNbqY0yIgaQg1Yn5MSxlbFOoK6UQ2Dp+6lcMTwFLJlz7y6/YO
	 Hl2W0TR62bIlqd1qYJk60w1hRwZ4IvGlppHvfXwCgwrM4HVaEc7nnTpbS05VOMkRqyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vlTwnspV;
	arc=none smtp.remote-ip=74.125.227.132
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94E75606A31A
	for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 08:13:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94E75606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vlTwnspV
Received: by mail-pj2-f4.google.com with SMTP id 98e67ed59e1d1-3b497279c25so738334a91.0
        for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 00:13:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796890436; x=1797495236; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hFZZeUocXFzBieY80Hqih+L9B0S6zDv2/a4Q3DWqqWI=;
        b=vlTwnspVlfiLbukXem24gRz76M6EbJQR39oelnyZyHdmJ8PlQG2/o2/iEIKYRxWz61
         +2kG0fYhP4O46ZYNxwbPfz4naw9CEsbTTSc5QUZGfv8fHeFMMZlXlMTmEXv1xNMScukM
         9WD9zROFnQdGb5ayajNmZOGc8bfzV/M/mkQLf5QbS1Se8KcpE0dplWp8am9SQhHHg3cK
         LW7ONdT0uVRVKOZno5SrXLa8MGK2c1ZQAjaT2Jg6PqgluElmKJkbj4MoIHjtlDo/vbqA
         tXzkswVQIxYbM3sQ8s8XY6ZXVqD7eYg8anXcONBkgOuqlrWwD6cKsRGfkNJv+qJxp/u4
         ceyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796890436; x=1797495236;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hFZZeUocXFzBieY80Hqih+L9B0S6zDv2/a4Q3DWqqWI=;
        b=yhYtT/xJyBNtNl8PySpREp5/nsenyUEzAElzOarHl/PWtpTneArZCWkWCHaGOB0Xu2
         nV1iab2/sK6VbfutROI9COJLIstyL2L1hVBXd7NrhkBAl30fBpmk6VPIEEhStUuW2bjx
         1jG/xBIlXaoZc8vUhqBBGAUFWhG5RYzzhs2tqj2gAjfmTFNzvb6oGbixO08U5Aefwduz
         9uUjiM4oKY6vIrS1w+w8T77O6JhtLnLgkWYEwFJJFfye6X5yqEyTYFCZWD1VSQ1oKpDu
         23SVKf5TiDcfzhhssC7Mjg1AmTwfABAcXhc5bAXrT82CwOULU2YHG0GXQqWaONyDzJ9Q
         Ad3A==
X-Forwarded-Encrypted: i=1; AL+hErF8AbKi0tkMinFY2b1mmquBw7PluzuDNBDNSky4p/mn+Ij/stzWGy58QdlohsIPpyxVksJw7y2tDQdjvQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uE6geygX4Br2tCARZUDKZXVUw9tXrMJJ17vIvVfArEcdpYy+ST9
	UZjTa4KMgl3axDbKuYHrRlnSirgA9VuFA48pBP0WXSkO1O2WU2kk9LQ5
X-Gm-Gg: AZFdTZf/P4E1DeGyNEax2pgpynx7cwIweNbi3lzZXWJCpAYnbTlH1Y/oi1rILlAUBeK
	9C1EAk6AzokFGOMTZUPDklAT3NRItqo9hDhJxo1ogBG+SgwVGhyynjMR7xNVPuFmJ7bXR50WY0O
	p2Y/zn7xkaHHtkYiU7WZ+T2xKIHlCcLuC9EYatRECMhVqKg5q+INJbwOE2UAZMnElg92O/T36tT
	dJqJqehCYfdV/nSdPz9eGMPf0rBo+fAfc1SFfXeZ1MvvTIgwMNwwOB6SMzEsIO7aMMLmL+w0m8T
	euJB8d+Kqe6IAn8saHwqT3DWc9p7P81dZBPwqkLS2R0g5BP7RverXhs5OhqAJucZA3hUu6qOGSI
	2K6qG3m7uJBOPLQ+0zVu0z4lkb1Qj8GbksqnrXzwqWr4MxaUgpxit1RsaPRBazwjRcSe2kImi6e
	kH/o/8OUiEdC6vMxMWlTtHaSA2/7lyH34G2+P2Q1vXziv+hGGoFDrFQtBmMUcD2/u+cB6BKmaIz
	/nbyxPX7POTIPQiMTeK42cbUXdPInEwFDpM2PPf1yYGbTz5rFoWIMbdlTeNbxW1Pag1ULpx5Njs
	VHq65Hq57uxpygkwruuNsi5Lf8xbjWZItijaOtRU
X-Received: by 2002:a17:90b:390a:b0:3a0:9640:803a with SMTP id 98e67ed59e1d1-3b86f17bbd3mr5627431a91.5.1796890435821;
        Thu, 10 Dec 2026 00:13:55 -0800 (PST)
Received: from kernel-lab.tail5e91bb.ts.net ([38.80.189.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d40b826sm2830332a91.13.2026.12.10.00.13.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:13:55 -0800 (PST)
From: Yingjie Wang <flashhhhha@gmail.com>
To: Damien Le Moal <dlemoal@kernel.org>
Cc: Jens Axboe <axboe@kernel.dk>,
	Niklas Cassel <cassel@kernel.org>,
	linux-block@vger.kernel.org
Subject: Re: [PATCH 2/2] null_blk: lock zones before closing them implicitly
Date: Thu, 10 Dec 2026 16:13:07 +0800
Message-ID: <20261210081307.471116-1-flashhhhha@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <433a04e8-6fbb-4d5d-a273-243eb2e37222@kernel.org>
References: <433a04e8-6fbb-4d5d-a273-243eb2e37222@kernel.org>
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

On 12/10/26 11:46, Damien Le Moal wrote:
>> +	null_lock_zone(dev, zone);
>> +	spin_lock(&dev->zone_res_lock);
>> +	/*
>> +	 * Close the zone only if it is still implicitly open and if an open
>> +	 * zone resource is still needed.
>> +	 */
>> +	if (zone->cond == BLK_ZONE_COND_IMP_OPEN &&
>> +	    null_check_open(dev) == BLK_STS_AGAIN) {
[...]
> Hmm... your commit message rightly explains the race with writes that make a
> zone full. So here, if the zone became full exactly between the zone_res_unlock
> and the null_lock_zone(), this will change the full zone to closed, which is
> incorrect. So we need to check for the FULL condition.

I think the zone->cond check above already covers this, since it is done
after null_lock_zone(). With this patch, apart from device setup,
zone->cond is only changed with the zone locked: in null_zone_write(), in
the zone management functions called from null_zone_mgmt(), in
null_set_zone_readonly_or_offline() and in null_close_imp_open_zone().
A write that fills the zone sets BLK_ZONE_COND_FULL before releasing the
zone lock, so if it runs in that window, the check sees FULL, the zone is
left alone and the caller retries.

To check this, I made a debug build with a 30 us udelay() between that
spin_unlock() and null_lock_zone(), plus a check at power off that the
nr_zones_* counters match the zone conditions. I ran the race tests from
the cover letter and a new one where 6 threads issue random writes,
resets, opens, closes and finishes to the 6 sequential zones
(zone_max_open=2, zone_max_active=4), 20 s each, with memory_backed=0
and 1. Of the zones selected for closing, 12438 had become FULL by the
time they were locked (86809 EMPTY, 34601 CLOSED, 1505 EXP_OPEN). None of
them were changed, and the counters matched the zone conditions after
every run. With only the zone->cond check removed, the race tests with
zone management and the random test ended with nr_zones_imp_open wrapped
around and writes to empty zones failing.

> More generally, the unlock and lock introduce a tiny time window that create a
> race with concurrent open/close/finish/reset operations as well, so this is all
> still very fragile.

I agree that the windows exist, but as far as I can see they can only
make the command retry, not leave a wrong condition or counter:

- The selected zone: an open, close, finish, reset or write that runs in
  the window changes the zone condition with the zone locked, so the
  check fails and nothing is changed. If that operation freed an open
  zone resource, null_check_open() no longer returns BLK_STS_AGAIN and
  nothing is closed either.

- The zone of the command: nothing has been changed yet when
  null_check_zone_resources() returns BLK_STS_AGAIN, and the retry starts
  again from null_lock_zone(), checking the write pointer and the
  condition again. An operation that runs on that zone in the window is
  simply ordered before the command.

What this does not bound is the number of retries for one command under
contention, as each retry only means that another command changed the
zone state. In the runs above, no command retried more than 5 times.

> I am not sure how to best remove that race though. One way this could be fixed
> is to have an atomic counter of inflight writes for the zone so that the search
> for an implicit close zone can skip zones that are busy with write operations
> or any other operation. Not entirely sure that would be enough though and we
> may also need to serialize the zone management operations with a work queue.

Skipping busy zones would avoid waiting for a write, but I think it still
needs a fallback. The busy check would have to be serialized with the
start of each operation, otherwise a zone can become busy right after it
is checked. And when all implicitly open zones are busy, e.g. with
zone_max_open=1 and a write in flight to the only implicitly open zone,
the command has to either wait for one of them, which is what this patch
does, or fail although an implicitly open zone could be closed. A work
queue for zone management would not cover writes, which also change
zone conditions.

So I would like to keep this approach, and in v2 add a comment stating
that zone->cond is only changed with the zone locked, since the check
relies on it. Would that be OK, or do you see a case that the check does
not cover?

--
Yingjie Wang
