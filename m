Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798166849;
	b=dLF4LNqQsZtEvAeNDRoe+UY0yQTBkz+mxvdrp849rnfZCj4VRP+vTjlEUgrW4T7PmFtg
	 HSuznf2gj8pd2G2rnDXshpO3nAUvzg2a/Pw6KWAQoPaeszxHOel32+LjRptAQVKJ7x7AF
	 FSCg7ZSMtCLrRV21iARh1wLKyiauqVrzxyOkwc74e9lD3SG1DhXENX2D2hWnfoPEkJHxi
	 fkYYBH3LhrOJ8pzaHSxaexz94EDFMFRvk5ADjKHq1muFBzRkHw/6HfgCyhCJGcIOdQYWh
	 1M3L/cEpAeRsXhr2vp30H4xrO3o8JCKgkkoSLV7YKsI74f447x40XvV7MpxAjLAfSDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798166849;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=XFrTnVCgEN5EFnAd6YLEVRCoXQp+WAQDLOpRVW58GJA=;
	b=N/OYSSuKF6r3UobWwwVS2LT4XFsT0aaSzmoZNERnNcAiCsnM0iC7sEtpLlbFG89JeOn/
	 63CIEI83XqFs2bc1xJf2iqBxOejUAgtAAa2rGWaZcUF47vstThXJ9DFGRqr9Y3TPQjWTI
	 uiiXn+Id5etIDzurh03K7UhgwtSlCruKPb1QDKp0qPs5vwuETfDPmKBD+jbZKpik0gSVl
	 VhvIR22aep+3vM14KxqYQueTZT1L5XSjif/FsB972GePGZ8rZ4rKLBE6/8NwPmHJfMGWR
	 ZyQqI2tjD82DL8Q0xg3g6Ln4z0yy4M7d5tn9p6Ho0nbDBo0WEIRaxJlleFcHsFoFBBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kaihong.com;
	spf=pass smtp.mailfrom=kaihong.com;
	arc=none smtp.remote-ip=115.124.28.124
Received: from out28-124.mail.aliyun.com (out28-124.mail.aliyun.com [115.124.28.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2110C606A31A;
	Fri, 25 Dec 2026 02:47:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2110C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kaihong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kaihong.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.1489507|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.112267-0.000274773-0.887458;FP=11953809008794778740|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037034184;MF=wangxiaolei01@kaihong.com;NM=1;PH=DS;RN=6;RT=6;SR=0;TI=SMTPD_---.kVZhyCH_1798166838;
Received: from nj-vm-261.pxvirt.local(mailfrom:wangxiaolei01@kaihong.com fp:SMTPD_---.kVZhyCH_1798166838 cluster:ay29)
          by smtp.aliyun-inc.com;
          Fri, 25 Dec 2026 10:47:18 +0800
From: Xiaolei Wang <wangxiaolei01@kaihong.com>
To: viro@zeniv.linux.org.uk,
	akpm@linux-foundation.org
Cc: linux-block@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Xiaolei Wang <wangxiaolei01@kaihong.com>
Subject: [PATCH] lib/iov_iter: remove leftover while (--nr_segs) in copy_iovec_from_user()
Date: Fri, 25 Dec 2026 02:47:06 +0000
Message-Id: <20261225024706.194348-1-wangxiaolei01@kaihong.com>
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

Commit 3d14928eb4e38 ("lib/iov_iter.c: use scoped_user_read_access_size()
for iovec user copies") converted the old do { ... } while (--nr_segs)
loop in copy_iovec_from_user() into a for loop, but left the trailing
"while (--nr_segs);" behind after the closing brace of the loop body.
It is clearly unintended and differs from the correctly converted
copy_compat_iovec_from_user().

Remove the stale statement.

This was discovered by an LLM.

Signed-off-by: Xiaolei Wang <wangxiaolei01@kaihong.com>
---
 lib/iov_iter.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/iov_iter.c b/lib/iov_iter.c
index 28daa3bbe1826..80cef54460f56 100644
--- a/lib/iov_iter.c
+++ b/lib/iov_iter.c
@@ -1479,7 +1479,7 @@ static __noclone int copy_iovec_from_user(struct iovec *iov,
 
 			iov[i].iov_base = buf;
 			iov[i].iov_len = len;
-		} while (--nr_segs);
+		}
 	}
 	return 0;
 
-- 
2.34.1

