Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797702240;
	b=MkNMaczBPj1cs1/y2EOYZ/AiV5VwlIhE4jhYzy3dNqmlAE6hQ5Ixn6lJLENXCBQsC/7M
	 2Vghx0MhQbSVIAM9YvmyrjqJd7iG+jtok1M3naSsvWnMaH9Bvm8ekZv1tAJcjE+Hl9lfO
	 ZRO7IBuNQo6yvT84Vy3og+zwodgg7EbJx36fnzfZn4+BtIMfudwe168LkV6pslaVxVFKW
	 zZwM811XgBQow2AH2v15i30Nzh+OJ/xEaYgdSFvWg1a0Yh6hI17GBIpsEaXaKur3iIUhC
	 BPagWAKc75/okzvzW5IiNatXODY/d5W5UkXS8rwlccrxJrwO5lbA2BDc82ws/pUa7Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797702240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tk9g47olsWQ0KIRIeNMYGHlCkrXRXoi0gd37v4YX4Bk=;
	b=1kJ2PRIQ5K9NhZvgGrmf7+95ebly/FvHyS4yEIds1OXjZpKONyjOvfHJW8je/+sEyFzw
	 R+t/bmugwhwkmqsILsrCE90xGHlDiPmT4yQVPBNEOqMI5bV4Q3kxxZ24Ez8Jzo1f+Jb5E
	 DEVpnEDNy7ORM/JLWNJVw2mAu91nINWGUcZzIYETgyLmd2/CBEzFTE+lFxEsOMhtFGXx3
	 M2FIGfMDcm5HKkhIKlfmxpcEaMEAIPyTTVfgsu+AOLHffR/x+GYQfhoX8rHKfuUNe1VfS
	 SDDu0nC3OqmEPZVG5rF+O3bDYC/cFZL8KOPiobzVQWHx1ukz6h2khah7CBxr2x4fsmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nC9ucEOF;
	arc=none smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67286606A332
	for <linux-block@vger.kernel.org>; Sat, 19 Dec 2026 17:43:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67286606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nC9ucEOF
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3bcc2169730so20054181fa.0
        for <linux-block@vger.kernel.org>; Sat, 19 Dec 2026 09:43:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797702238; x=1798307038; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tk9g47olsWQ0KIRIeNMYGHlCkrXRXoi0gd37v4YX4Bk=;
        b=nC9ucEOFn93x3+4tr27dB+AFF1u23Fe5uY8UChhnwCjh3dVhhB7pQxzJl0F/O7ca1X
         aA7Ux17R7VlmPXGH/KxXy0OAnK7WYwzwUgm/rDbGQrpc7j3lprLnLZl3Wzll7MuobYLu
         xfVuPok8IHVeFi8WR/jROJn8cVryKE82p+M+tgS+rOqD+zEE+VGWBmIU/kBAIuM8fkQG
         VQUWvVjsv9BfQ4YRqjScOFltgWRT2OIVD20d+eRWbxMkKwdBM/Ss6gZ1W3+xLCfPemAl
         P4zAqS8iNdJbm1zQezbCIgbEn+l0/91jqnNm/Hi03nZiXJHEU1GMKioR5USQWOhnd5H/
         6GdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797702238; x=1798307038;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tk9g47olsWQ0KIRIeNMYGHlCkrXRXoi0gd37v4YX4Bk=;
        b=zqZk2t/lxDMqb1iStrdBm8xx6DbakkJIIbf7rmhjw0Dr7DyEZrZVsWXX6qS3TBOwvN
         mt6fo6OYm0XPeYfSX/qrxScxVd+8h8VV8aa/bWxT+1GZSCxIpxdTIDlMyM2RUHsRDJWx
         DcSt1i10nhyKPPLve6ZjbUOp7BmSHMdHjxWirO1feQXNZQ3o5wTwveogITgkjMqpPmwO
         3QQDfkj9ouZ28sXUl2eWMZkQhk6Dw7lrHE1Ki7C0fQL5gWNsmADn+dN6ixyI4AniL/+x
         /49yP9uoh0PJDKlOyLdEjMkxxRMRrLyFt+e5OARklz1NV0oEjqaAEZkMSN1rXmnf4zdH
         8JLA==
X-Forwarded-Encrypted: i=1; AL+hErE70Ugu7C+v4vuy74MQZp4jUj6Crmc6XZ/3iQQ0sM6EdalDEXEgo8ohF71puJThFyx1vCR/jDwGcJD47w==@vger.kernel.org
X-Gm-Message-State: AB4q+uHdbmLqVnF3J2fzyroM5kEnw4vzvPydQMnIO7AmQbvV972v86/k
	7VHe1yDKGvJrqf1U4S5BKKkflyHz02+AUDChkQdnkCVGOGXPmoz0c91P
X-Gm-Gg: AZFdTZeAqMoCN0PNQTIKtFAJXdHmbTNqZT+yitZhNd0QbgWGWXAi2B1zwRfsd+z9zJl
	7Hp2TvB3GddyCmKRc4G3LTX4ArilW1B/g2TGHOLr3GWnTUKjswm+qjM3PTnXPJYju/tYIBf/7eE
	82ABYTHBZNn6Uo5lbgSIULnFu2nZDq6aGlWIuuB5Yc28IEOYOpvlyePARB2JVbipuz9wkujyTgm
	uqxgXHW7twEJ79UY8YLzwDHNlS3lWGjweEBCyWll1LiIqqVdT4ALr13KZcvmRd+6tvskTLcQsI8
	yUgAZlT4lWcN4OsljjMnLfGqiqESweYiwpT1/wn4fe6Z5OCbpaxCeHrOI3e9tmJgcwzKZGC+qE4
	PnVWFUnSnCKUrIOagFXGR5LuZsKnnrwbyMp8j3fQCtfwsNUham2zqPNxc7O4x3o0VPIhUepU3BQ
	cRkVquxmdKCfpd9Sl32SE62kdatcESBw9BDZJ/OEl3lm92OrhmDL5wVd2jvKTMEzBcjmUkUNeE9
	veXA/WVj0QE0LtKibuphNsC7ATIYJH/QhOy2ALVPLQ2C2X6z5owl5ydU+HXCAx7TRdGeqGp+I5X
	bVVXQ5fBHO0QxRV4Jnc6CMXvAcPj5P1bVNFcjEok9+JCAC8=
X-Received: by 2002:a2e:be23:0:b0:3b0:2572:6516 with SMTP id 38308e7fff4ca-3be7c9be4f7mr4668521fa.6.1797702237859;
        Sat, 19 Dec 2026 09:43:57 -0800 (PST)
Received: from linux.. ([37.152.182.117])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b753c28sm6340071fa.28.2026.12.19.09.43.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:43:56 -0800 (PST)
From: Ali Doosti <01alidoosti@gmail.com>
To: idryomov@gmail.com,
	dongsheng.yang@linux.dev
Cc: ceph-devel@vger.kernel.org,
	linux-block@vger.kernel.org,
	stable@vger.kernel.org,
	Ali Doosti <01alidoosti@gmail.com>
Subject: [PATCH 0/2] rbd: two fixes for truncated watch/notify messages
Date: Sat, 19 Dec 2026 17:40:30 +0000
Message-Id: <20261219174032.61962-1-01alidoosti@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Both rbd_watch_cb() and rbd_request_lock() decode a payload with
ceph_start_decoding() and then read through the struct without
consulting struct_len, relying on the peer (an OSD or another rbd
client) to send well-formed messages.  Every other
ceph_start_decoding() user in tree checks the length before using
the unsafe ceph_decode_* variants; these two sites are the outliers.

Found by code review.  Compile-tested on top of v7.4-rc7-350-g015013480955
(x86_64_defconfig + CONFIG_BLK_DEV_RBD=m).


Ali Doosti (2):
  rbd: validate NotifyMessage before decoding notify_op and client id
  rbd: validate ResponseMessage before decoding its result

 drivers/block/rbd.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

-- 
2.34.1

