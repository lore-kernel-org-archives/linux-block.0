Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307423;
	b=Gwur/QBrKvbOZb7cmehtg6olOlGqkuMjpyMlE5PufjxqyrYCmfe8Uo57zBwuB1oFsT0Q
	 8+EBrVY7YwnMyB9dJNrXqsHUrJrPN43YR1EUNlUoz8EzqSpoFywvBWYXvpj+ZnlQpH0+a
	 PZTL/xBmW36xK4V3DuHkVYzyuJzrNYRA3A1Dyu9OTYTHBQ8ABLySBtc87AvchdlT6Hk+z
	 eRGuYmwx9zhvd0J5h7DRtUHSX+W1v/MGawRFbqp+cPY8rVhiZAzU9mUUHsrIED9xCF1ME
	 WFPruVLuKQ9f+YaDx5drpAX16gqdCbxz2fiktA3JRhL1Ap2Sn5xRGGHxe+AG4iya90g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307423;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:Date:Mime-Version:From:To:Cc:
	 Subject:Content-Type:X-MAIL:X-TLS:X-ENVELOPE-SENDER:X-SOURCE-IP:
	 X-CLEAN:X-Fangmail-Anti-Spam-Filtered:X-Fangmail-MID-QID;
	bh=CJA6iY1oOBICkO42T0AcdeA0kXf2dmz+nI4M8UV8CNI=;
	b=K45CembAT9XhEMkVpGqhXiveO2v6xJ8Rb5vxi+zTFCHAia+1lpNTo6OKauULTw9NaEaw
	 TTzHHUuchf7do8oAmRvetXTQDgkxwr0di/qRjdUXx8ZDLlPAfOzXnPBGXVifM0wOZCFey
	 MMqGcSOLn04pxG4P0GcADkPBMilLpahDWYIpkJy1XYkT3A5tBOaeeEHK+FbDH3cubYPIn
	 ptNpVZeVOPQCjb0vlrXVIDngmVTGqSOrlrsk5xqlFqdQiJRFozTPFDsKfc4Si4WBK4rWK
	 TvrCKUUmV8E49wvBjht2/VS/TI0OxYGbF7USmPyiwFYRxzoQXFIW/x2wxrmNaMgWtTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=Yxwc+7Qw;
	arc=none smtp.remote-ip=160.30.148.35
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2C2D606A32C;
	Thu,  3 Dec 2026 14:17:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2C2D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=Yxwc+7Qw
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jgGsQ50ncz8XrrJ;
	Thu, 03 Dec 2026 22:16:58 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1796307418;
	bh=k+qFUwXgGVf1kFL5tE2KgbSbW3Ua8jDmwiIVEdd9kjw=;
	h=Date:From:To:Cc:Subject;
	b=Yxwc+7Qwa0o6ESd4TWFB4uSi3UOSCizTnerXmHs9tCUQU4uUbar1lCxuJKqX/aLwE
	 y+xtZvhz5PfZmsmmUTMMCwqxMVavrrRGKbjlmceJh7KzJfbIyRyM+jBSCX4TAechMv
	 1dy3wkmJ5qrImemS8EzC+QDJ0iv80vA53PwDtMzgHuo95E/1omMd6W0OmZNPD2Zrvl
	 Z/Dz1ZXBpdTRuKQu1Mo5/TYo/DHKPU4KFuwDuslwvlVI4VjSpxuouVuMrANV82g62U
	 SPc2YjS3M0XDfOA1Wzbg4lqjXxVnQ5MIGYBo35/7MMZqGgNJMc7AJeHnkFPIbMTXFj
	 Ys3Zud75dYYqg==
Received: from xaxapp04.zte.com.cn ([10.99.98.157])
	by mse-fl1.zte.com.cn with SMTP id 6B3EGn10018286;
	Thu, 3 Dec 2026 22:16:49 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp04[null])
	by mapi (Zmail) with MAPI id mid32;
	Thu, 3 Dec 2026 22:16:53 +0800 (CST)
X-Zmail-TransId: 2afb6b1179d50b8-d5c31
X-Mailer: Zmail v1.0
Message-ID: <20261203221653261x0AJFl6sJzpbEVtvd_-sh@zte.com.cn>
Date: Thu, 3 Dec 2026 22:16:53 +0800 (CST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <axboe@kernel.dk>, <linux-block@vger.kernel.org>
Cc: <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: =?UTF-8?B?W1BBVENIIDAvNV0gYmxvY2s6IHJlamVjdCBpbnZhbGlkIHBhcnRpdGlvbiBhbmQgcXVldWUgYXR0cmlidXRlIHZhbHVlcw==?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl1.zte.com.cn 6B3EGn10018286
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Thu, 03 Dec 2026 22:16:58 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B1179DA.000/4jgGsQ50ncz8XrrJ

This series fixes five independent places in the block layer where a
value from a partition table or a queue sysfs attribute is accepted
without validation and then interpreted incorrectly.  Each change
rejects or bounds the value before it is used; none of them changes a
valid path.

Patches 1-2 are partition table parsers.  A negative Ultrix partition
size is sign-extended into sector_t, and an AIX LVM start sector wraps
in 32-bit arithmetic; both can create a partition at the wrong place or
with an impossible size.

Patches 3-5 are queue sysfs attributes: nomerges, rq_affinity and
write_cache.  Out-of-range numbers and prefix-matching strings currently
change the setting or are silently ignored.

The five patches are independent and can be applied in any order.

Testing: each change was exercised on next-20261130 in a QEMU/TCG guest
against an unpatched and a patched kernel, with a valid-input control
for each patched path; the individual patches give the observed values.
The series applies to 253f86660c1f and was built with CONFIG_SMP
enabled; checkpatch.pl --strict reports no errors or warnings.

Shao Mingyin (5):
  block: partitions: ultrix: reject negative partition sizes
  block: partitions: aix: avoid 32-bit wrap in the LV start sector
  block: blk-sysfs: reject out-of-range nomerges values
  block: blk-sysfs: reject invalid rq_affinity values
  block: blk-sysfs: match the write_cache strings exactly

 block/blk-sysfs.c         | 11 ++++++++---
 block/partitions/aix.c    |  8 +++++---
 block/partitions/ultrix.c |  5 ++++-
 3 files changed, 17 insertions(+), 7 deletions(-)

---
base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
