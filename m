Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822984;
	b=eGsnPo9HwniNLQd2s0nWGml2t1VtGTjLcUyy0yPPHRdpCsMQvJPzPbyYNZc+XUL3zi7a
	 08KclIVEde1+iMuckEKXajzwtZ55GZN5PdFACW5y9FRrkaMf28wHJC3YrsjZM9iMuOEYr
	 NpgndER+//9kqchFeS+hsz8tVVjTdviPjSspUrCqUGQ01y5oNWMwR3YR4ydTCH4NkYbhX
	 12DCkwoK/wvhR1xDwq4UXeueCyQ01zyBA5C53mmZ/7SlCfOOi7Al0x1LM/KgupzkWJtPN
	 yQ73codC91M1OanVa8FX97gWh+X3byBf2wL8xIOrvPjT59HTVBAMhK7E2e4B1mqtU7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822984;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZGCrCFsqFt4/+qrbDWunk4J8Up4V5Mi0PBrK0eCXlSA=;
	b=IHAPWT2yTBkvl5xG5aLDB48AO6J6886Q/XE+ep3Qj36A7HSzsxbwUWPdIpt2wsu+Y+wY
	 k16s0HZi0gvKUcPVGi9JoA8R/R9E/qRrAYBd8Dm8AkLEUzzwfyY0naKFR5ah1QgcPTMMS
	 5Z5et5p72qTPkUyDCLsznYT98gkPyEz7BZXhP8O9evbwER45w4RIdvVXyg2dpULd/3qMg
	 2Fx5aytvXu/K6vducvPAltdYgh3mSr8zWf4wJQo4FbTXotZI0yI6/MERYTj/dPsPcS2Wb
	 KEPC99BTmk5X4nGEHW8N0f0ckbL2UQGDLO+WjpEfZETJYMdQCEXDRU/hJwosb4PGvJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hv3E44jC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="V/dgSdHl";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BAD5606A69C
	for <linux-block@vger.kernel.org>; Wed,  9 Dec 2026 13:29:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BAD5606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hv3E44jC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V/dgSdHl
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9BEhKU1062992
	for <linux-block@vger.kernel.org>; Wed, 9 Dec 2026 13:29:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZGCrCFsqFt4/+qrbDWunk4J8Up4V5Mi0PBrK0eCXlSA=; b=Hv3E44jCS2juD9nu
	SXxZom/pYvSfeZvoGOLq46ZalP4V8m0AVGt5lhZuYAh3hCpw/c90pQVMBAdSgAFi
	dHizomd1/PmzCyhjIw8KMw7F/vQfSW/jx1SD6bIA5kqfGhJG79Hl7nxeccheXIVp
	3RlgIQe/n771u1ZFAgBRmG7y9oaGCeicwEMOcRipRcPk2Zdw6tpnHwdwv9Rsu7XE
	pAxeWEo48kbwG9zBQS+uzWcVowWqggbfAhGYJUXKikRPI8RlYUq+YsjqzkwRht2+
	xHZ8GVkGKzCKqWbjqYyIt+3g/HUGjtD/Mj8g6XymS59xiaVO+Mzwx2HiHgaTArNo
	LygDDQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf5xqrfa2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-block@vger.kernel.org>; Wed, 09 Dec 2026 13:29:43 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9495a1f5e47so176641085a.1
        for <linux-block@vger.kernel.org>; Wed, 09 Dec 2026 05:29:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796822982; x=1797427782; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZGCrCFsqFt4/+qrbDWunk4J8Up4V5Mi0PBrK0eCXlSA=;
        b=V/dgSdHlUZvn3kVF3TpcjsLRK6/lz8pi4qPh6qSLrhopMRuj9h2Vrnrg1DPImqgoOJ
         PM3K1HaDi1EAHEC9MnrDHsNpIljjic3wPAPmv1r2x9G0/dabfgPAG83X5YnB/6nYfkC5
         qFacYT4xsFpbYhnRG9/K+FEBugd8Vxxy/NejS3U8SzEe7VwCrlZ+4GSEGl/3/QhvfR4B
         EbTvZBW6vYnN1mJ3VthTnn+7FVn97L/m3aA4P9B+1RVO5ba0rL/c2TlxMzisXSdV2k1Q
         J+c1q+qW8HkXgU6spj6tGgmdFojEmrOls1gqSZvTFXpvah5r4BR6gFzj7EK60+MZ1x4X
         nneQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796822982; x=1797427782;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZGCrCFsqFt4/+qrbDWunk4J8Up4V5Mi0PBrK0eCXlSA=;
        b=bp5Sr6kKYaqAUs7ZNwmukEWlljv+0CO8FPPDGwFbYDrkeNQUqpAoTj7uYoZASsoIu2
         AHrNUXXtLAOqR35k6mbAJpGJGAxpOjNwkowB/IaqAl71gLKD9odDyRC3eAaRmZFQG2uP
         4lKVKgPzBauY+0vkQxokoOocEksjmmRcTOLzxNvjfyCOiNOEmz29LlsLjC35+ANQTXct
         7h18tRGQ6Zk+8hAFDY9SxXhXL3JwZ/Q/L6V4/LHq4rUqRi+gy/+Yr6jWzwQGik9x4WrV
         nLkf/ytIDnbgQ8cV5Pl/ZHO8hCzhfrLSRl8+mK1/YJK0SF4dtowlbErWRcgwYlNxywNQ
         Z6dg==
X-Forwarded-Encrypted: i=1; AL+hErHV8GpW10CtOKbTtmwap09bpsQLFrpznXxXEUdtcc95GY/ACZ/l7YvmXCF7PMr19C23/hp/lcHjD6d/5g==@vger.kernel.org
X-Gm-Message-State: APuU4Z9QE0bpYzDPr9T8Dh0wjZ2iLwFziB3Hmx4IokyMSybVMQ0x4azL
	uD9Lf/5uvd0KnrxiYKX30xCzyMKEcRKpZIdKfFyNQjWE0LKWkqhierncT3v1dLeMTKWIJepOTQn
	s05NJBDUs2uFlNaaDT6JWNWnHhXqrtxQXllnUC0Y7z6tnxuKCd4GulKxD1HPG2E1ZoQ==
X-Gm-Gg: AZFdTZfUGB3k2GY2uKxJlyCVNzIDahQVU/vSP4nvR/3VIyy3iFVJYA87+xXKtZldfLb
	PjeHenwbiDbkSxm0mVlz94YSXCXrYitRw2mPp3rB3nd4oAYIkedabEsS8WSjcdGWLzqRo1JYQMc
	fE+DaXM/aJ/+lVqX2po8Azj6bdCpZoZD2z4IGbRS/kkOlkMVoaxivZfnJloqoSvBeCth6NMf9WG
	7Tk2B/hXTDx7tcq1EKzYWenQGsSLO5KALxr35YSlLgSd216tNMLdrp9dPu0WUJb4YD5nXmQwRQ+
	+RqPfUadVeefBrBrjnhlspJ6ckHeNqtVNSy1ugy62aGr+JkRuLc/3A2WcsdU/ibfeLkInwIaw35
	GODfYCht38QonkA1XfTi2748RdD9XZb1BplMEMhvcX4Kkgx6B2TYEWHhpTaNtJ8wm4aPq9gmMBe
	HzEFRAwd05fotqxWs/Kj2o+14h8cbnYX9KzlJd7MwPOiMy3qXzg/6T6sdFqmGtmVPxKa8zSmgOO
	JIoYE7wYN5nYAGkp6NQzkEhkCn1
X-Received: by 2002:ac8:5d8c:0:b0:55c:a5d2:c1d5 with SMTP id d75a77b69052e-55e7da0f0a9mr34853861cf.12.1796822982268;
        Wed, 09 Dec 2026 05:29:42 -0800 (PST)
X-Received: by 2002:ac8:5d8c:0:b0:55c:a5d2:c1d5 with SMTP id d75a77b69052e-55e7da0f0a9mr34852871cf.12.1796822981586;
        Wed, 09 Dec 2026 05:29:41 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:34e1:94a5:f7e3:6faa])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0f23d5b5sm46110225e9.4.2026.12.09.05.29.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:29:40 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 14:29:35 +0100
Subject: [PATCH v16 1/2] block: partitions: of: Attach partition fwnode to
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
Message-Id: <20261209-block-as-nvmem-v16-1-da95d4f75e18@oss.qualcomm.com>
References: <20261209-block-as-nvmem-v16-0-da95d4f75e18@oss.qualcomm.com>
In-Reply-To: <20261209-block-as-nvmem-v16-0-da95d4f75e18@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=OJWyTiaB c=1 sm=1 tr=0 ts=6b1957c7 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=1F9jiJWphyhxmvBvXugA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfX3U6/GAHw3GOX
 vyllnfRW6hE94at/wQ7arv33HLNBes280tjJN/2VmDGY6tpa0snClZc02BgKDk+bmf4D21Dxm5T
 ygFtaELIK32yrNnpG+NDxX/8+xSGFzc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfXxLCjCt/ue7H2
 zaKRsls8dtJ3feAFlUSJGQWce5etptZTpVX6ypTdYtRPx3/hmSJiGGgjqZ1QmHGasHUwLTaJXWl
 2REjQ3forNRasTuyQt9VeCDK3MhWS2vgzBCD11qkEoKR1ZHNokbZPDKDhd0yJ4p9LuTteB1QbJ7
 LN6vYVFY3aDwq1Tndb8kdG2n1vFVob+C3Sh31TZZogNWzHwvHwjTGvmJgyj7LSdggLwwtUvZhiR
 Nyp1uYtimlMIhPGDWkI5jteWEeVs9VtIIKWAAr6qCerWVHkrfLFxgdncEraHVO5teFu2MxUhoi6
 B67kRx7F+AkRi9JVm1hGncG3WmQRYJffgzrt0TNutE0KoptY+3dfxqYKl9x5N0R5fjoofckG7PT
 pM0xl2FVXVzCuGXUMGdIiBojC2RiwkqddW5YYNg+qltS0K2r1mkpqsiny7QLrFqQ0KHYTnsnxzm
 8dAUPNLD9FO70UVV9Vg==
X-Proofpoint-ORIG-GUID: KHnrg8-bijElTxsMpyNI4_lf-G3sqtJl
X-Proofpoint-GUID: KHnrg8-bijElTxsMpyNI4_lf-G3sqtJl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090050

The OF partition parser reads offset, size and label from each
"fixed-partitions" child node but does not associate that node with the
resulting partition block device. As a result a partition has no
of_node, unlike the whole-disk device which gets its firmware node via
add_disk_fwnode().

Carry the partition's device tree node through the parser and attach it
to the partition's block device, mirroring the whole-disk case. Only the
device tree node is attached, not the firmware node: no driver ever binds
to a partition, so it must not claim the node, which a device that does
bind one may need, such as an NVMEM layout described by that node.

This lets consumers describe per-partition properties in the device tree
(for example an NVMEM layout on a partition node) and look them up
through the partition device.

No functional change for existing users, partitions without a matching
device tree node simply get a NULL of_node.

Reviewed-by: Ulf Hansson <ulfh@kernel.org>
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 block/partitions/check.h |  1 +
 block/partitions/core.c  | 22 +++++++++++++++++++---
 block/partitions/of.c    |  3 +++
 3 files changed, 23 insertions(+), 3 deletions(-)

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
index b5c59b79ca7cbb28d4d93478ee1c80908f76ee9f..d609c424331b7857ca222fb06e68fc1a71bf47cf 100644
--- a/block/partitions/core.c
+++ b/block/partitions/core.c
@@ -11,6 +11,8 @@
 #include <linux/sysfs.h>
 #include <linux/ctype.h>
 #include <linux/vmalloc.h>
+#include <linux/of.h>
+#include <linux/property.h>
 #include <linux/raid/detect.h>
 #include "check.h"
 
@@ -110,8 +112,17 @@ static struct parsed_partitions *allocate_partitions(struct gendisk *hd)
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
@@ -139,6 +150,7 @@ static struct parsed_partitions *check_partition(struct gendisk *hd)
 
 	i = res = err = 0;
 	while (!res && check_part[i]) {
+		drop_partitions_fwnodes(state);
 		memset(state->parts, 0, state->limit * sizeof(state->parts[0]));
 		res = check_part[i++](state);
 		if (res < 0) {
@@ -247,6 +259,7 @@ static const struct attribute_group *part_attr_groups[] = {
 
 static void part_release(struct device *dev)
 {
+	of_node_put(dev->of_node);
 	put_disk(dev_to_bdev(dev)->bd_disk);
 	bdev_drop(dev_to_bdev(dev));
 }
@@ -294,7 +307,8 @@ static const DEVICE_ATTR(whole_disk, 0444, whole_disk_show, NULL);
  */
 static struct block_device *add_partition(struct gendisk *disk, int partno,
 				sector_t start, sector_t len, int flags,
-				struct partition_meta_info *info)
+				struct partition_meta_info *info,
+				struct fwnode_handle *fwnode)
 {
 	dev_t devt = MKDEV(0, 0);
 	struct device *ddev = disk_to_dev(disk);
@@ -343,6 +357,8 @@ static struct block_device *add_partition(struct gendisk *disk, int partno,
 	pdev->class = &block_class;
 	pdev->type = &part_type;
 	pdev->parent = ddev;
+	/* attach the device tree node only, leave the firmware node unclaimed */
+	pdev->of_node = of_node_get(to_of_node(fwnode));
 
 	/* in consecutive minor range? */
 	if (bdev_partno(bdev) < disk->minors) {
@@ -449,7 +465,7 @@ int bdev_add_partition(struct gendisk *disk, int partno, sector_t start,
 	}
 
 	part = add_partition(disk, partno, start, length,
-			ADDPART_FLAG_NONE, NULL);
+			ADDPART_FLAG_NONE, NULL, NULL);
 	ret = PTR_ERR_OR_ZERO(part);
 out:
 	mutex_unlock(&disk->open_mutex);
@@ -564,7 +580,7 @@ static bool blk_add_partition(struct gendisk *disk,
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

