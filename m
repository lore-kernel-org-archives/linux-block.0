Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797702298;
	b=SE3um8YNFB4VWq/dqIfTb4labbiSc2JDtc7MiVD8XvL7ufRtVP2pp60MEM3eya+zTc+8
	 9zvVPRhUZnQdyQcffIcCQz4Vz6sWhls4QvxJVmofyj1FScjSyI6eETogEO0h1wcbr35Ob
	 pj6up9eLiRzQOVftt6HGcTWIUu0mdRIk3AcF8TSerKeo6YUnW1jt8EeprH+JNAgezVoZl
	 AfBEtKrnovHmoJLbGnQlAIxSwkTnnTxhBOD7IPTNqGCOYyJNlxUxxKZkk8KaN9eqdUIDK
	 AzMEwXd1nwL7nt79p0rIIsKAEslMWSB8+ti8UmEJscgY8C+aK+CvDYpzRYlMPKh0Qyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797702298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AdqV5oObsIj8v878yeurIl9wCCLCyTUKOPHJmZqgaRU=;
	b=0foGOSEiEWOhh6mWgAa07aSxmAh7UxK5jmjlPLvajX3cmCqGELMIyC0dn2aq8BBRae64
	 7mwHO8j/ycvZczArdmcrTaeateOGfk98zzbBetXTjU7h+vrDHKPSIX8r9JeKX0EgdOGOx
	 /i3+dV0NR4fK3GZr8Qpv0tod8qbgTMbnkME7qG9cH2qHinxu/inZVqKTssMp+O3rWb5PY
	 h+h9QYzql54s6IYnrFonUvPcSsKYcxLWFJ+kCBQeb5I1/rN5Ow9VdJ/rTvGJqGTP2dFfK
	 nF9EcY1r2VVGTKJAiKZBpHj0zVb+sGDycp7PxNWpvkfHbSn971Ns1ECzfZve/fTxotA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xLUaHEhy;
	arc=none smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E837A606A332
	for <linux-block@vger.kernel.org>; Sat, 19 Dec 2026 17:44:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E837A606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xLUaHEhy
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3ae5ab4fcdcso28928771fa.3
        for <linux-block@vger.kernel.org>; Sat, 19 Dec 2026 09:44:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797702296; x=1798307096; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AdqV5oObsIj8v878yeurIl9wCCLCyTUKOPHJmZqgaRU=;
        b=xLUaHEhyjXbNRvRNp7bbsPszHsLwqmXpLCfqHG3gh+/NIHfJQQVF/VDILXZAY3utQa
         /fQHgGOWK5JRXPHET/13fpLYidJZ8fYijTn6QjoVV8D83LgeuBtAIVUYuyY/iPQVfVKA
         jRv3fJbkYpnUjJ45Fqpq0tjdPGQOGmCtmCbVMMYX0guA+YSKZKg2aNZeDN0xOTMh1+I3
         detuKF7IMaDIGEglh34bVSK9yVh5OsJzXvJuKlK6ONAiMmjpUFu6DwCj4vR1veivy5zL
         YvHVmGnArETjLoeBNw/4RESZzErEquDwUB0rWzsK8LmHuo0ImMzMBpkf5CZwku3vhg/P
         ps4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797702296; x=1798307096;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AdqV5oObsIj8v878yeurIl9wCCLCyTUKOPHJmZqgaRU=;
        b=YQzlsIQqQ7DXyuBF73JvttnXyysEtg/7yVSzfipAGOPbCrC77yg2j89iBizN/hW4J5
         lFD/k5vmfWtH2frr4c0YZo8dlf0pDmfFiFWzKXBMAwCAL/kRVJUKQMgIW7Zw7BVcaM+K
         TMcjahV8v2D4ZsWuQdWzumdqNxF2r7wEDW2Owr8NOFpgg4egJVJtOdYrBlMkvyYK7bLb
         hHy0rjYRYt6XcCh1IeJConntPf65E0dl9uosYKF6OeSSz1r8OeE3zetZzxOgkFgkLDO9
         fpWfQtr83BmRkCpXCv2i6y1i6Jv9jf/1m92RJVX0axRh78PXedBh/gQpzS2A7T1dtimD
         u4Cw==
X-Forwarded-Encrypted: i=1; AL+hErH2I987uTAMbcwy0Hqtybjpiz0VT0BDt9szLowGpgqrO3pjKS/a8QIy+QP1cg84l68/y3C2qBAfMraZ0w==@vger.kernel.org
X-Gm-Message-State: AB4q+uHDoLS0RmzLMxJx9wmRAY5y4GomrYcyevlsgfS7kmoi9hqe21dR
	oGNWI3fHVnxynMzqBLqcmL49S01X42R4SU8pybcIB9gZ4GwxbCQ1ks7y
X-Gm-Gg: AZFdTZedFX1sHuTjvl6BUDPQLLWoUO9Se/+ubqdN/32Xko+3lmP1RRvuIx/ltyVLsEw
	mquX2umlpakOjAkc3oCUMCH0gjWLMYVOZdX48zCo0Bh3ikjyM0zumPkbMUmELtF3MoW7wzg0Qon
	PXhsQpuiVYNl4ctqFhlWXwSYgmtfgaKxK0hRLx3Bwt+joRFV+6uA4uo15julafk0D5WRi5zXzP5
	uWilx6JF8/NJX9v204uThUC+OP0eANpuxo3p646IFwHxw+NMSbL3ttQzJ+Z20QlrmqooBICqiJ8
	lgJT7p9HZyE9EU2JIAoHg++SSbogZPyfRwuI3OlgWLpRFkksVqgeNFg0Fi51W5psln2AjJH1avT
	qRlYSuIr5Zrg0+guI25f1iho0p7t7H9Z26GtZUl08BORZtjFmLpLSKmbeuS4Bp5Rtx7l1qn/M4M
	QcCQfSDZJ2+jHVuu4WYKx63YjINeK7ukDiCX1QMjAe4fNrAH1bKmRVWi5xw37O1Xsxqzqs41cZr
	Yjw0OxXBkQYiRxokoPfYlTJvT9vXISZG1YMnWuDHNLP+NZNX1zI+mmfWPMc2Wlb8et6iXIfTK8S
	fEa7BZP9UBI9jCl2sa1wiTxp3jgUgw7ZhAsklViEgnaEujY=
X-Received: by 2002:a2e:be0e:0:b0:3b0:2ea:3cf4 with SMTP id 38308e7fff4ca-3be7cbaab94mr5188041fa.8.1797702295870;
        Sat, 19 Dec 2026 09:44:55 -0800 (PST)
Received: from linux.. ([37.152.182.117])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b753c28sm6340071fa.28.2026.12.19.09.44.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:44:54 -0800 (PST)
From: Ali Doosti <01alidoosti@gmail.com>
To: idryomov@gmail.com,
	dongsheng.yang@linux.dev
Cc: ceph-devel@vger.kernel.org,
	linux-block@vger.kernel.org,
	stable@vger.kernel.org,
	Ali Doosti <01alidoosti@gmail.com>
Subject: [PATCH 2/2] rbd: validate ResponseMessage before decoding its result
Date: Sat, 19 Dec 2026 17:40:32 +0000
Message-Id: <20261219174032.61962-3-01alidoosti@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261219174032.61962-1-01alidoosti@gmail.com>
References: <20261219174032.61962-1-01alidoosti@gmail.com>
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

rbd_request_lock() decodes each notify ack response with
ceph_start_decoding() and then reads the 4-byte result with
ceph_decode_32() without consulting struct_len.

ceph_start_decoding() guarantees only that struct_len bytes are
available, so a truncated ResponseMessage -- say 6 bytes with
struct_len set to 0 -- makes rbd_request_lock() read the result
code from whatever follows the response in the page.  The value is
then returned to rbd_acquire_lock() and used to decide whether to
keep retrying, treat the peer as dead or give up on acquiring the
exclusive lock.

Check struct_len before decoding.

Fixes: ed95b21a4b0a ("rbd: support for exclusive-lock feature")
Cc: stable@vger.kernel.org
Signed-off-by: Ali Doosti <01alidoosti@gmail.com>
---
 drivers/block/rbd.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/block/rbd.c b/drivers/block/rbd.c
index 5c0be4eb9e78..35d780a065f7 100644
--- a/drivers/block/rbd.c
+++ b/drivers/block/rbd.c
@@ -3815,6 +3815,13 @@ static int rbd_request_lock(struct rbd_device *rbd_dev)
 				goto e_inval;
 			}
 
+			if (len < sizeof(u32)) {
+				rbd_warn(rbd_dev,
+					 "malformed ResponseMessage: v%u len %u",
+					 struct_v, len);
+				goto e_inval;
+			}
+
 			ret = ceph_decode_32(&p);
 		}
 	}
-- 
2.34.1

