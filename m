Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133934;
	b=OOu/5u/hxJ8qP40WjUyCRqsFPB6rFC3yaOJCINKWY/OywnX0PlX79lTlDi0tc658yAWy
	 TQrwiHU7vmulkwpO9X0sc9keec7y6hzdmHmq/1TMYgxNTltgbEDuwmp63svHsyoDEg1gZ
	 JB4vRmPgHqPNx2n2M0jzM1/vcppUkB72Gu1T+I569G1r2RcNu+17uYEpfllHCcbelPnv3
	 S5BZnqx8osR9IAOkGBwt8qojedK5A84S8z+2zxMwywLomzhSZ2SBFSFn58qxAnNtCYzjP
	 TeFuc4a5zf4SoqLwz9jdtiB9Wn0Tm47kWaYLBA3kUNz7Hguctq/jkiWBRzULpD8U2zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133934;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=q2LLXgfqwD+xrLJorPVwTBLDULLlABEy70l/ShybkrI=;
	b=X0HEVCHuvPK02hJwCeGr1e9Ko0Y2ACFQx1g35lSIwPRVywIyn7Q87P4TtUJLWoHTYIZW
	 prKQ1erx+OXhHZ/wtiEVfD5FMX6B/GXxtyGcj4QDHyBNANR7vy0MVNcwXPRyraEhYjSeP
	 HZ36Fjr8ohoi/4hTJERdbhqJeOSEwmFhPVn+Xl77DF5rtSTXNRpo1OvO2vLn+jMejTnPF
	 SvdwBX75ULdDBdvUKyZHgmRUNHDO3oIueezApV6PuDwY3on6qtP1ePeU+LY7MxsrqQNfQ
	 bXkhRNP5cHf5EIE5kLwop2SsMpouk1WMHPAIyLDj4ePHjU2DTv8b1OaKjJ+aLBr1y/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ecXSdaIT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z8p1firQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AB0F606A697
	for <linux-block@vger.kernel.org>; Tue,  1 Dec 2026 14:05:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AB0F606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ecXSdaIT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z8p1firQ
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1MBe2654707
	for <linux-block@vger.kernel.org>; Tue, 1 Dec 2026 14:05:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	q2LLXgfqwD+xrLJorPVwTBLDULLlABEy70l/ShybkrI=; b=ecXSdaITtII9IvKm
	pD9JJtr13+Oy0FpaOG9CodFHCguIWYhi9rskDdOFTjzVahOm/YKqX64xL6RHythD
	WgRC+hsFns7JMH4XGJAS9GkihnIU38YFCD/7cirI+20kXSYBBa0ZJKpyxjNAmVXc
	KiAeOvM2r/SsUIRensh8I+54hdlmDaXz1YSSDUAjHUQLtgNdafo6ylqoR8uvtq+m
	yahO6qb0tvL+Sac9K/+OqtNn0hcR7wqSpkSNwKmoefHv43N6XGiVnaWwYaaBOI8p
	xpdPdmVqHzNaCMcy1aFQ83VfNDvSXub1GiwyU58HP9pE63sDTlAKjNpViUA0eT7T
	Mv7IEw==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9nb62nmt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-block@vger.kernel.org>; Tue, 01 Dec 2026 14:05:32 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-86c3a053d9bso159696467b3.0
        for <linux-block@vger.kernel.org>; Tue, 01 Dec 2026 06:05:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796133931; x=1796738731; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q2LLXgfqwD+xrLJorPVwTBLDULLlABEy70l/ShybkrI=;
        b=Z8p1firQ66cyrhasRw/ApbxuXZ3Ckh+8PbZMLD8as/SrkbEbTQswjlX4rhr/z59gnU
         nshVAe26EAFrdpQsL00u86UvKqi2KtlITs88ROw7WxG4cLLwBHgXlCGKWPy3rBfzOPaN
         tuP+I3dw7AvmYtwtcbdwd5WOdA49cWT4P3CoEzFZZOuvEx0yEBJ+xjihclopzTh4HTNO
         6Wp21de/7b0g5JVJ/V6Tmo00DtWTk7JBKs6F5J5Ty7c/0XSjyS+2EhY+QkNFLZYEWuqg
         E0t0pS5pXzttohg4UO83fb5icprJ1+/6vDA6F91rVxkhf3CTHgU4Z/VHCM7rDBAHZ/Pa
         61Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133931; x=1796738731;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q2LLXgfqwD+xrLJorPVwTBLDULLlABEy70l/ShybkrI=;
        b=etAhZI7a8ej4DPcRNsCXhpHkWFPw8aTpUwZDpAB+NpJC08LVcAIWQfpTKBGKZy34Kq
         7cL7maiQefE2G2dDfSZ76mmNIPD5fvc/1MNs93x8WrxYBAbe+zJbwWl8XaGFPq/nhrgg
         XrOXPDbHR5tcWPzd5CSR7mCCjqx75pdCUwuZpcZZD6F7jxPi+nC7dbzjLW8NeC8yWgEO
         +ZbFq5UcWw+Ha5HYBkG4ew4UNNFQ0ukuV7tbt9kgpOsNpDXDTDGL8/sz7qGi61ghFCJX
         IsH9KKag01/VLijJkIHFcQc47e565zG7p1vmE0b/EP4CaDytKmF1rzaA4zBn6s2MCnch
         6Kaw==
X-Forwarded-Encrypted: i=1; AL+hErEQR7yv4ay4Y1BfHRNUeDafMTPr5wSXMGYK3H0gK7G7LT3L+eriOXR8EhaLQdJTzroCmShfjQQxvpl1OA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9tRdT+CsDw7Mn8P1bUOxfNgOxQxugAFSLW+NUV+Dprr720tHlD
	8vU6X0JbMNgo4kG+rLDwT+CAZZy+xXFI24bUBTIj+54PyRTT62RCbdTJgKWNrlXEcJc4bZ7wSuJ
	MCXufWajwbLeoM9N05yaI6JuYDb1+DJ2/sXOsJXHy/dwY1xW6L2QYOcIm0Sq0yc2Oug==
X-Gm-Gg: AZFdTZfqYYiv/kjF6RdTxXpDTIX5ri4e6YUORc8StnYRrTvwqGMppz4ZyHCHVR56Thm
	+U1WbRzlv16LJ1OSu63tFlD5WNZrDtQQflMLj8mkuDEqC22Be9Em3DC5cVKJGm7Th0wlAUFb8RR
	pW/uptrJkEEqIY3wTpeKRO97Hc34YsJIbTSCOCQWhsaA3ZZD//tO28K/d+hI3R2ar7rIVLkRv7l
	9w+mOw+XTkFJwGYd4n/b+heQGamIGVrHm1OKOKuSKnen7eF4XR/VJ1KlWrglGnJs67VU7o/62Nc
	MBSmTe6GXoJOaPZMPsLtSBLZqbA99/uN2N/uGTQlOryghBn+X6z0PashBgSDKjp0ezghI5OAAaf
	40NGK8AsStynR8UPJ2MA4Bq3U76VrFwS943lzdPVaotPkMfhHMXsbSjLBHKfjKd807Vc8c9c6ay
	9WMJqD7bKB1ssk18Ln5fELvwiJL8kW614UveWNiR+3ueKi0NJIZ1HcLWpBNfLnMAHwIGxxHOM49
	283GKLVRyKF6ovR+1cQ3aUKWO57
X-Received: by 2002:a05:690e:140e:b0:67d:a253:ec51 with SMTP id 956f58d0204a3-67df43ce1f4mr15820543d50.31.1796133930928;
        Tue, 01 Dec 2026 06:05:30 -0800 (PST)
X-Received: by 2002:a05:690e:140e:b0:67d:a253:ec51 with SMTP id 956f58d0204a3-67df43ce1f4mr15820439d50.31.1796133929997;
        Tue, 01 Dec 2026 06:05:29 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:2022:3328:5af7:2b49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bba6a0d65fsm538404065e9.3.2026.12.01.06.05.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 06:05:29 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 15:05:24 +0100
Subject: [PATCH v14 1/2] block: partitions: of: Attach partition fwnode to
 the block device
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-block-as-nvmem-v14-1-3a07f4ff246c@oss.qualcomm.com>
References: <20261201-block-as-nvmem-v14-0-3a07f4ff246c@oss.qualcomm.com>
In-Reply-To: <20261201-block-as-nvmem-v14-0-3a07f4ff246c@oss.qualcomm.com>
To: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Jens Axboe <axboe@kernel.dk>,
        Johannes Berg <johannes@sipsolutions.net>,
        Jeff Johnson <jjohnson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Balakrishna Godavarthi <quic_bgodavar@quicinc.com>,
        Rocky Liao <quic_rjliao@quicinc.com>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Simon Horman <horms@kernel.org>,
        Srinivas Kandagatla <srini@kernel.org>, Andrew Lunn <andrew@lunn.ch>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Saravana Kannan <saravanak@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Eric Dumazet <edumazet@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Eric Dumazet <edumazet@kernel.org>
Cc: linux-mmc@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-block@vger.kernel.org, linux-wireless@vger.kernel.org,
        ath10k@lists.infradead.org, linux-bluetooth@vger.kernel.org,
        netdev@vger.kernel.org, daniel@makrotopia.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Christoph Hellwig <hch@lst.de>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1NSBTYWx0ZWRfX7EI6mb9U2hav
 /p+NaZSJ6a11Z+K0WdSi+2XJYlccSRiR9yot9dJQhhAOIpGnzCCCVX3gU7h1ed5C9lvSGOfJh2d
 gvYByr0d5BTXM66SLeXudS0RbziFUNc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1NSBTYWx0ZWRfX1TXkFalo90S1
 CwvDTzewjF3t+vBv+1MaLpJWvkGMlw5nEOvKb7SWga3kPtSX5kZWKySbTWPH8gDtceZJSHSApvU
 sVPKhM7p7WtXd7NBJV0VvjY6FeBqxm1MXtzC9vVLuSK4FGhOGW5nFRalzs7nFDXgCYLpX76IHQQ
 FGjq54s6i/fU210zUzE42L6TgcKhTvZd7StZV9/Hz7ddsiDXFg8R449EmfXdfYApOuxlsmV2bD+
 RkgpbBLxgHq+mQbmdisOBRFAQeobQjB10rd2ysSlCd0ReVmOnTMaKE8MgS61ytM899AfoIZM1Oq
 mP7a7mRJ3+EhZ9O/x6gtuGtlaQwiFp6K58t015B6nroThBbwTvFP6svbLpKjM5ghhj9GZJH9u2M
 B44QXBT5m0n3wIWgj1bmlWsKYFmTKlk/1H4oNytfp+SNYQhT1eaZJJBTkFAtP+mK7zTKBIw6IKb
 atRG/s5dj4kNeQASYPg==
X-Authority-Analysis: v=2.4 cv=fc44WEQF c=1 sm=1 tr=0 ts=6b0ed42c cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=_IYX2gaGVZBpxN60pRUA:9 a=QEXdDO2ut3YA:10
 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-ORIG-GUID: DbyCAe74kUDGIO1wRZtCb5pG_O3bc2VJ
X-Proofpoint-GUID: DbyCAe74kUDGIO1wRZtCb5pG_O3bc2VJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 adultscore=0
 suspectscore=0 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010055

The OF partition parser reads offset, size and label from each
"fixed-partitions" child node but does not associate that node with the
resulting partition block device. As a result a partition has no
of_node, unlike the whole-disk device which gets its firmware node via
add_disk_fwnode().

Carry the partition's device tree node through the parser and attach it
to the partition's block device with device_set_node(), mirroring the
whole-disk case. This lets consumers describe per-partition properties
in the device tree (for example an NVMEM layout on a partition node) and
look them up through the partition device.

No functional change for existing users, partitions without a matching
device tree node simply get a NULL fwnode.

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Reviewed-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 block/partitions/check.h |  1 +
 block/partitions/core.c  | 20 +++++++++++++++++---
 block/partitions/of.c    |  3 +++
 3 files changed, 21 insertions(+), 3 deletions(-)

diff --git a/block/partitions/check.h b/block/partitions/check.h
index b0997467b61a54a8a621b9c155c8329289649460..326081499d9a6be730dbd659c110449cfa06921f 100644
--- a/block/partitions/check.h
+++ b/block/partitions/check.h
@@ -17,6 +17,7 @@ struct parsed_partitions {
 		int flags;
 		bool has_info;
 		struct partition_meta_info info;
+		struct fwnode_handle *fwnode;
 	} *parts;
 	int next;
 	int limit;
diff --git a/block/partitions/core.c b/block/partitions/core.c
index b5c59b79ca7cbb28d4d93478ee1c80908f76ee9f..eee954df1ac6ef7dd4f02ad5c9d49aed778bf015 100644
--- a/block/partitions/core.c
+++ b/block/partitions/core.c
@@ -11,6 +11,7 @@
 #include <linux/sysfs.h>
 #include <linux/ctype.h>
 #include <linux/vmalloc.h>
+#include <linux/property.h>
 #include <linux/raid/detect.h>
 #include "check.h"
 
@@ -110,8 +111,17 @@ static struct parsed_partitions *allocate_partitions(struct gendisk *hd)
 	return state;
 }
 
+static void drop_partitions_fwnodes(struct parsed_partitions *state)
+{
+	for (int i = 0; i < state->limit; i++) {
+		fwnode_handle_put(state->parts[i].fwnode);
+		state->parts[i].fwnode = NULL;
+	}
+}
+
 static void free_partitions(struct parsed_partitions *state)
 {
+	drop_partitions_fwnodes(state);
 	vfree(state->parts);
 	kfree(state);
 }
@@ -139,6 +149,7 @@ static struct parsed_partitions *check_partition(struct gendisk *hd)
 
 	i = res = err = 0;
 	while (!res && check_part[i]) {
+		drop_partitions_fwnodes(state);
 		memset(state->parts, 0, state->limit * sizeof(state->parts[0]));
 		res = check_part[i++](state);
 		if (res < 0) {
@@ -247,6 +258,7 @@ static const struct attribute_group *part_attr_groups[] = {
 
 static void part_release(struct device *dev)
 {
+	fwnode_handle_put(dev_fwnode(dev));
 	put_disk(dev_to_bdev(dev)->bd_disk);
 	bdev_drop(dev_to_bdev(dev));
 }
@@ -294,7 +306,8 @@ static const DEVICE_ATTR(whole_disk, 0444, whole_disk_show, NULL);
  */
 static struct block_device *add_partition(struct gendisk *disk, int partno,
 				sector_t start, sector_t len, int flags,
-				struct partition_meta_info *info)
+				struct partition_meta_info *info,
+				struct fwnode_handle *fwnode)
 {
 	dev_t devt = MKDEV(0, 0);
 	struct device *ddev = disk_to_dev(disk);
@@ -343,6 +356,7 @@ static struct block_device *add_partition(struct gendisk *disk, int partno,
 	pdev->class = &block_class;
 	pdev->type = &part_type;
 	pdev->parent = ddev;
+	device_set_node(pdev, fwnode_handle_get(fwnode));
 
 	/* in consecutive minor range? */
 	if (bdev_partno(bdev) < disk->minors) {
@@ -449,7 +463,7 @@ int bdev_add_partition(struct gendisk *disk, int partno, sector_t start,
 	}
 
 	part = add_partition(disk, partno, start, length,
-			ADDPART_FLAG_NONE, NULL);
+			ADDPART_FLAG_NONE, NULL, NULL);
 	ret = PTR_ERR_OR_ZERO(part);
 out:
 	mutex_unlock(&disk->open_mutex);
@@ -564,7 +578,7 @@ static bool blk_add_partition(struct gendisk *disk,
 	}
 
 	part = add_partition(disk, p, from, size, state->parts[p].flags,
-			     &state->parts[p].info);
+			     &state->parts[p].info, state->parts[p].fwnode);
 	if (IS_ERR(part)) {
 		if (PTR_ERR(part) != -ENXIO) {
 			printk(KERN_ERR " %s: p%d could not be added: %pe\n",
diff --git a/block/partitions/of.c b/block/partitions/of.c
index 53664ea06b6540e3d1155141adaafac7286f2d21..4fc7c80c407de42b2b31be2c82e0e6bc2a30c9e3 100644
--- a/block/partitions/of.c
+++ b/block/partitions/of.c
@@ -3,6 +3,7 @@
 #include <linux/blkdev.h>
 #include <linux/major.h>
 #include <linux/of.h>
+#include <linux/property.h>
 #include <linux/string.h>
 #include "check.h"
 
@@ -62,6 +63,8 @@ static void add_of_partition(struct parsed_partitions *state, int slot,
 		partname = of_get_property(np, "name", &len);
 	strscpy(info->volname, partname, sizeof(info->volname));
 
+	state->parts[slot].fwnode = fwnode_handle_get(of_fwnode_handle(np));
+
 	seq_buf_printf(&state->pp_buf, "(%s)", info->volname);
 }
 

-- 
2.34.1

