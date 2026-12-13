Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797170961;
	b=KGvMPTqhdSNxXd90PqwgiEOj3SOVi4YC83HKfQBEbgRagQXQLqhhtO9YpfP9ns+7CU/V
	 8DGt2BdnNXSpgeYPdN1RfEwQnlHumhoTYav4909GcDW3mdv/spI1s+5ZUlcOgN4zOPX1W
	 BYJ1MqOzb51UjKE/L0BbeAmT670fImOKXXGm0TUCc9J0xQHDhSOUDPwGxjT13iZebd3He
	 NMkfZEy6WMDcye8yznx2TG+EiJqdeXcHDSJjltOtA0G+MN8Id1d5sOkcYetoC9PySUCPX
	 9zb+9BWQWLcfe1/gCMm1hUYZK9BtLTScDsfQESjtZYSx+vmoICXLh9Vb5S9kA21jurQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797170961;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=xIRxOm2eWExviF2DRwFflLrSVaxeJw+rOIBY655Ut+Y=;
	b=aZkuN8nmbJZZ2CBMxAtKjccJwZdPpZnr0+6igJxHbRjTT9auth3zCPbngXdAkYa9yxjH
	 W8cQCpQeJe5ASxf1vj0mu7W7aEOC2Dhz911V7rVqqG7i+tTa6UAA8/qPZd4i0r3WT361V
	 2LKLW8F3P0RlFgoxzB35mxck0UEn72hHvgU7iDDtlRXuaZeMxHU4Pgo4LLQFKbfBibmZY
	 ICjo4dBvoXMx6ghMDWKcD9uzYydqiMbqKEhK938ouvyZ/27VGEw7R2sVIr1+BohKZ5GkY
	 Rkdaij3fac6RsKsAA2a88zyG1waI6eFkwsjJRrZW0tUejrC//AfYUSjIxi5aNN9FAPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TjHT49g0;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23B0D606A329
	for <linux-block@vger.kernel.org>; Sun, 13 Dec 2026 14:09:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23B0D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TjHT49g0
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-949dcf80821so262533985a.0
        for <linux-block@vger.kernel.org>; Sun, 13 Dec 2026 06:09:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797170960; x=1797775760; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xIRxOm2eWExviF2DRwFflLrSVaxeJw+rOIBY655Ut+Y=;
        b=TjHT49g0woO4l+zbOBGkUrXNIBRqIVkp9Wg3WScuafEfLSuzf5zpoA07kYwDJw1aAr
         VZMcow3PQ3ru0Fyw+zmvVBgfoCF2CP9yThl8ttkP4WEILAGqkKHH31GCaAudEnKSVzxU
         CuDPSHhAQjcU7h3vU6AdX4u4wTRFUKsOdzDTBoeUI3J/WJ2bE2W7lFFd2s5gwETEVaSL
         pZdc+2zDRTENQFgxv7QwdRvhpvTtbMPGI3KM+QGmkCVh3MsCgD7Hyt9hDYlv4StzpUbr
         1+3FNHAKRUrGI0d0tuvIjQ8j/VCrwegzHxiDstXWAhZWWvt0pPIsIXm9O/61alfjvhl0
         Ov5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797170960; x=1797775760;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xIRxOm2eWExviF2DRwFflLrSVaxeJw+rOIBY655Ut+Y=;
        b=Q63kF0IaBM+FQRHF0gfjb6cS+GoppM+4frQbZOaf74JSWJl+LuYj9oPikhKcGQaSvJ
         qLtNGloTnfsppAfWUi2VmQFwY1HOxcXKLmr3UfbgmQHYaddP8ueXQODOV9QwkDbC4g2f
         rl9g3K4EkfKp5WD1ZiHGYsBQIgDwDbPNOth4OFWyINyQmnjdrF+eZz1Im0ndJiuqYC1M
         widGpHnWu8qOGz6AiJTgAQNT9OleV1xFMUn4RwY+TO6SRr2injMmYJ0gP7atelKusl2e
         2RAgJDdLkhiyeyr2jfaNxKVrt4HCX1Dqkq9S2AZQFqV9S6WCCSpXpYhxFAgmZKLqJ66d
         ++3A==
X-Forwarded-Encrypted: i=1; AL+hErHbH3+czE+X2F1ZBto0RBY1YFdRsk0MTZyMD0YZ6Ydq4OjgIQOjP8Cch+8GWPsFFaOEM1XZe7g7+8wVJg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9Q+kuy4zuOPsx6yuGjcsPxTCA7F70BqMSal60ct05949m2Q0ik
	jlZ5nw5navGsivf0E2htG2CsXs/ACdcjrD3Msek/mBdhPTQiQ3sPm2D3
X-Gm-Gg: AZFdTZf9oNPj1is1zR+FXrhzp2icbJKn/rkLsD/pv6MbwRcOIKkeEnSnmg40T20Mc+2
	/ftejqnWzb1v71kaDzgjEd40at32tBCZR1ruTabTpfAAwP8YtlsUZpaSoZAnHIG8Z/ZRwT/MjNd
	gl80g3vfHmbCPagIfEH8gZxBah/OL20EsGo2DqKDqri6DWB4d1spQjntkRr5yP99S7bvE84ajPy
	vsEu+e7yCEK6GqNZxK4lT3Al6SwlwwUNFvzqFMHI2+GtREWKM9WBrRY3OFkOLgm8dKO1rZa5XNw
	+gbkbQUNLluQM+5Cxd4U/FdxtOGPfjt5HXOaY0wqnzsVRTV8QxxIzDwDFLb5LcotZXaJgURGoLN
	rUpYNbYgrcXr7XPEXtEtrBsO35DdNo1tzL+yr4lbOIGgaafSiETQn0ylEAQcVo/5QWJh6+ZQTAG
	qn69dHBCTf8NYt9/Ubrmutz5t3IiWd55aKw9GcDtfer4ljjXzJTx7kxFSgyzgZDo2Al2WVusrae
	ZDjPoGdc6poi1TTjkuAQvwzf0vl27Miv8BVchN0H+0TywO2JLHpQqJjqWLRzKUlBbzOUCFNe5KV
	UHapa6jYiy2oTdW82UN5ZT6Je0U5wISzLYE=
X-Received: by 2002:a05:620a:3944:b0:949:5872:be1b with SMTP id af79cd13be357-94b003b1b95mr644840185a.39.1797170959878;
        Sun, 13 Dec 2026 06:09:19 -0800 (PST)
Received: from localhost ([70.8.223.26])
        by smtp.gmail.com with UTF8SMTPSA id af79cd13be357-94c229b7133sm160444385a.4.2026.12.13.06.09.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 06:09:19 -0800 (PST)
From: "Peter Graham" <petegeeg@gmail.com>
To: "Ming Lei" <tom.leiming@gmail.com>, "Jens Axboe" <axboe@kernel.dk>
Cc: "Jonathan Corbet" <corbet@lwn.net>, "Shuah Khan" <shuah@kernel.org>,
 "Randy Dunlap" <rdunlap@infradead.org>, <linux-block@vger.kernel.org>,
 <linux-doc@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: [PATCH v2 0/2] ublk: clear UBLK_F_NEED_GET_DATA for shmem zero copy
Date: Sun, 13 Dec 2026 09:05:24 -0500
Message-ID: <20261213140524.2c30e5e4cc5ee07f@gmail.com>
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

Hi Ming, Jens,

With UBLK_F_SHMEM_ZC and UBLK_F_NEED_GET_DATA both set, matching shmem
zero-copy writes trigger UBLK_IO_RES_NEED_GET_DATA and clobber iod->addr
while UBLK_IO_F_SHMEM_ZC stays set, failing with -EINVAL or silently
writing wrong data if the bogus index hits a registered buffer.

v2 (per Ming's review):
- Clear UBLK_F_NEED_GET_DATA in ublk_ctrl_add_dev(), note silent wrong
  data in the commit log, and document this in Documentation/block/ublk.rst.
- Add test_shmemzc_05.sh (loop target with -g, ZC and fallback fio verify).
- Fixes: now 08677040a911, which enabled UBLK_F_SHMEM_ZC in ADD_DEV.

v1: https://lore.kernel.org/linux-block/20261212135407.39d9568643f774ff@gmail.com/
Review: https://lore.kernel.org/linux-block/ax6KXbBCvkezCJIq@fedora-laptop/

Tested on axboe/for-next (181ecfccae89) in arm64 QEMU with LOCKDEP:
test_shmemzc_05.sh fails (-EINVAL) on base and passes patched
(test_shmemzc_01/02/04 pass); standalone repro confirms silent wrong data.

Thanks,
Peter

Peter Graham (2):
  ublk: clear UBLK_F_NEED_GET_DATA for shmem zero copy
  selftests: ublk: test shmem zero copy with NEED_GET_DATA

 Documentation/block/ublk.rst                  |   4 +
 drivers/block/ublk_drv.c                      |   2 +-
 tools/testing/selftests/ublk/Makefile         |   1 +
 .../testing/selftests/ublk/test_shmemzc_05.sh | 145 ++++++++++++++++++
 4 files changed, 151 insertions(+), 1 deletion(-)
 create mode 100755 tools/testing/selftests/ublk/test_shmemzc_05.sh


base-commit: 181ecfccae89a50d97cb56ff263bc89a30507c4d
-- 
2.53.0
