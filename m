Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635488;
	b=LNHp+TUeTZFjNqUTkyToivFJLQqZ5DRW+sZk6HBvkWs6/S02lfcDeKFS7kWZ8fS4hbHI
	 RapPx/AflSjJE+GvgogpbJLYyxw0oZnwkswgGPYv21NMjjdGyxeBO+sTyRNCyQe2swREA
	 hHP2ZukKGGm++yKNwansmYpCT+ahx5yWsxx+3qCPSB7KlVrQKB3ND1qTHAAgqF9awWc1t
	 5bR7Nv5yvkPwPd+9dwp2RapDZRi5QUT6RYwBWUhHYemOjcbFXbIG/TaE57DEyEcYnQycl
	 96EgeT6KMEiIBftIoY2NKi5uTDvcd3pSzZeGu8iSVThO0LeGaMTK7J4G6Mjc/K1Sb3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635488;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=u8b2HdtQEhf9pj/bTZr9gL7aSy/jjL0zkqa/5dwLUtk=;
	b=WuIUEXe0oBjaKjYWkHyTKds2GmGumRyrDTa6tc6SXo6A2HK/bvQFBi8mXOBOr+q84mZW
	 YUbqu3ytecaj7/pDeuSTKEedjpR7Q5lX1MEQC/46rj02dUvlG8SS5oIr6I/cZa8CS6pO5
	 lToG2vILwTjtygFT7evYk4pbCuBwI0nV6urdlYlLE0KVdidGB5qfOjz2TqGuUCVasY3IP
	 D4Dn9H25aIvZnZ7J7shXfqXZtnf4gCicA3ssk/Z2Nh455rEFBOhK9nttsRI1fWb/0j/LL
	 d+zUVxwy+Kn6h2d4m8V+5PztBcBEuM/nTtpEr3RxwWFpkB0+l+WupqfmBXsF/8FWy1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ktzyezbn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CPCtY8qw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A56B0606A321
	for <linux-block@vger.kernel.org>; Mon,  7 Dec 2026 09:24:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A56B0606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ktzyezbn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CPCtY8qw
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76jshs2839531
	for <linux-block@vger.kernel.org>; Mon, 7 Dec 2026 09:24:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=u8b2HdtQEhf9pj/bTZr9gL
	7aSy/jjL0zkqa/5dwLUtk=; b=ktzyezbnd+ctMQ68gXwnUXGXuuU+k9sP4xNGTp
	It/Yd/stLCa9PrxHQH8+eX+EsybyElPu9osnWzgw4BlyzKoVczDSqF9WsXC/j6DL
	n+3deeH31m+9UV0luZdKskr/AqBUCIl4Bd+fDpDD+0sHZ31qEINzUWZuFw4oxBkV
	xsMrYN/l+KrIGVMXQVdgt+JBSzcjBeb3tSb/7tUzsVUdzs+rL7CNqbPLdSUJ6x6C
	hjxgEab6g3qYfuwtBs8KVzY5eOkXQxkzPbZOqtxt8HgtpAesayjJOxKgxpB3ehj0
	UwmyCRF+OMOu9N8uuL72SUlkD5Duq5z4QPAkmhtmXD0Qa6CA==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbk56nkh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-block@vger.kernel.org>; Mon, 07 Dec 2026 09:24:46 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-99e0e6de971so587711241.3
        for <linux-block@vger.kernel.org>; Mon, 07 Dec 2026 01:24:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796635486; x=1797240286; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=u8b2HdtQEhf9pj/bTZr9gL7aSy/jjL0zkqa/5dwLUtk=;
        b=CPCtY8qwXGWd/KrUGUMcy3AUD4fsjT5KlU/JA017iu0GARK5McK/32DTBkovS5sg7N
         tQvmLnd0AT+lG3VqQ5PxKowQz2m86WxOvyQnrQfBA5zr8ixMvNfqIJFRYBcnySlj9AjQ
         BjZ5xFQAyWuFjrJc4zWBJX7LM8INqjbSILVv03+uLvvLikrJcnorU18bH5319E5Wogb7
         CxnwfUoWyjx4NVovoGy2AR9F70MutTASRJfdnmCcn38rsnYK0bZBOVo/pku9Gxojp8Xz
         kBhj+262TG9X7fK76Uk4gHwFJzWG7C4sXZkmelXrgSxCbHkNJqvxAEUWdRlzgje0ZUjX
         ZAKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796635486; x=1797240286;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=u8b2HdtQEhf9pj/bTZr9gL7aSy/jjL0zkqa/5dwLUtk=;
        b=WrM5WHhxTR7WPm6tamLYAWcEYFR/cwCJIpQwtZRwXhfrAuXRC7xQA3y6T19ri3zPM3
         i6O7n2CyjVZ7nHb9JVv7dF1R2Ks4LV5yLPlUyiyn5LNC4T6uj4EPZUFUT9Qsq6xGy1ka
         ToKFFm/2yNFlFeP0G2xnWw1xh/NOqtE/vA4CwwrWoNuI4KE34HoO298QB2SxZKsO81fE
         UBlVhNC6l4F1aIkjo4hpo7H1L8JRUrVyvBT/ngSY+jzWyu6WwLYn05qOmkjV1TAPDFzK
         Bq8MHKAjgT6UwVqIHyQLBAKTuhTjsPS4IMlqp3RHR4Re1B1iaLOJH/+4dyNLR6PX/sBf
         RBeA==
X-Forwarded-Encrypted: i=1; AL+hErHP+yJ/tTHDAGBm0AVpI7go+n3ngzdRvWfWjbkJFVigcn21+136rhxAXuMMt9qqc4o6Kd8bANdfwq8BTw==@vger.kernel.org
X-Gm-Message-State: AB4q+uF58ImHtsNJx48pPI1dXL4LhsZD49Egr4tx7Qr7oKiLJIijSV5W
	BrnqCHiqAx32/AMgR2M6/0CByqZpcsGl3hKPEwm1hk3kumY2Kuag2CciDxaMhemApkYQ9jC0oe+
	Nikb7Rh/FE2pdyZz0s06M9BI7EBKwEc9u5UzjdWZNZGFKMqGqFUlwz7hbRaM5FzGHDA==
X-Gm-Gg: AZFdTZed7k/2x1XFm0U7zg4g2QrJu02aLiNmg/3GsJRrVlj97R9ZPPfOCl+ZmRuTADz
	dkHyNSgOnrqh0J0jyTBPkZYLDSWEXNUOnlXbWDztpWqihNOj4W8mfgNSNMXMx2M3Cmj5ZTgvCKH
	VJQaA31fnCT+nIO8iTIY1cCFyqKx/33jMOHIQZU4mFk5x5uCyBwKO20BtTShFHY7kwSIGaoUhDq
	bj+d5mwNCoQuEJ5bfDLBvRieNomz1cjEyJDZStbLf3QysAWp2eIJwpB85ceRZw4iouLeAS3Qg2b
	/ZrhEif0qr5BbpMXbY44WrXq/EU3xS+Hnf8Bz/dNJpJs0wD4bsOCrszLveAK5DfH77T/PxLTIEY
	+K10CcS9GX2oWeadz6K44ct9oyQHYuJ4e68VL8MpTkF5vETQIYcEYPEfCS6JVhfrEYtxPYLgo9k
	eS1rOwLprPFoZiZezxZ6FrXljf7XCCIyLqn19wsPuKSmz7yXZ/Y/UDYxekfaWYugc/DZ2s7Dq6c
	XPGJItV7HOzrMdCz+gNOBH1R1UI
X-Received: by 2002:a05:6102:26d1:b0:7a6:a24e:8140 with SMTP id ada2fe7eead31-7daec7ff565mr8307412137.14.1796635485573;
        Mon, 07 Dec 2026 01:24:45 -0800 (PST)
X-Received: by 2002:a05:6102:26d1:b0:7a6:a24e:8140 with SMTP id ada2fe7eead31-7daec7ff565mr8307399137.14.1796635484954;
        Mon, 07 Dec 2026 01:24:44 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:2022:3328:5af7:2b49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e113sm23233691f8f.52.2026.12.07.01.24.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:24:44 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Subject: [PATCH v15 0/2] Support for block device NVMEM providers
Date: Mon, 07 Dec 2026 10:24:39 +0100
Message-Id: <20261207-block-as-nvmem-v15-0-3beab20f0f95@oss.qualcomm.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAFd7FmsC/33SzW6cMBDA8VeJOJdoZvydU9+j6sHgmQY1u7RLg
 lpF++4d5wKS416QbIkfePx/Hza+LbwNTw/vw433ZVvWqy7QfXkY5ud8/cHjUnRjICAPluI4vaz
 zzzFv43W/8GW0k4HIcSo55UFf+nVjWf58iN++6/p52V7X29+PD+xYd7vUjiOMPhcyHBwmyF/Xb
 Xv8/ZZf5vVyedTHUMWdDsVBaBRSZRIMXIpDY7mjmEPx0P6LUSWSjygOcjauo9izkhrFqmJdQGI
 /Ec2+o7iTgtQoTpXkGHTUIpKgo/iTQu2/eFUESGdS5mJ96SjhUAJgowRVjHAkcCyQY0eJZ8U0S
 qwnipkNTTLb1LvpdFIMNEqqJwqUjIsYyiQdBeFgIvg2O6jFsEtxoux0eD3nyBcBXevUfiVquHO
 wEkNvwngEjAjtdWMtWGymrPnBfxxzcqgdMtaGkxdhjTgZQz3niBjpkyvHWrHJEMSKkPXzJ879f
 v8HjA3bt0wEAAA=
X-Change-ID: 20260428-block-as-nvmem-4b308e8bda9a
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNyBTYWx0ZWRfX2KLXyeyjXU8o
 Hg/eaGpycnOsmTLN8UbjXneAevqrt8WljdZ+aVz7kZM5VcvFqiIUxvZinENPR/KPvi13G2ZJVOq
 EX56zxUxo+VemsefoidhUR3By06GAm0=
X-Authority-Analysis: v=2.4 cv=S51MU4sP c=1 sm=1 tr=0 ts=6b167b5e cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=VT4XjZGOAAAA:8 a=EUspDBNiAAAA:8 a=nS6SbYedgE1Ie_kpN5gA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=TOPH6uDL9cOC6tEoww4z:22 a=6CpsfURP9XNmmWg3j1mJ:22
X-Proofpoint-GUID: clxx_9Vs5tSq4O9VfsNk0BYDzeivinKD
X-Proofpoint-ORIG-GUID: clxx_9Vs5tSq4O9VfsNk0BYDzeivinKD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNyBTYWx0ZWRfXzChnn3BKD5zr
 qJdBjaFkF2vJo09qcYtflN+AZfnJAtBXvrEum2/bgCexhqnTXEsCe9287lQ8mVog99glPiNpejb
 YzPPbCjsI+y7b5+CilMwndi9o6Hf6phcbdnTY0XEpmx1jY6ZupBMWIy/d63M2/caOrVfh3QiIa6
 mFHFho/nxUPz2VEYfsJxRvmVca56+C5gdP2FXYOybmGc5InLERyOCtwkYw6QgdvgzA3PrgylIRs
 ztuLemVaJ9rp0Dqdbse/gZc+KTRS/T/RpFDXyOFmBp/Nj0sbuYEObx5hpo6ucY0ixgeOYQ8MY9S
 CandoR7n8+WnjHmFJVdQBrYhoaAibpSLkXfHZMHG38G4HrwcvGxbRm2h8dai/N9HtBhd0Ya4Gq+
 1LXXpbrsQaTMnfN72Der2JTzKCkskF4OFsQ7pXaLZEfAdIQgm0vN/6Ax3DkEf22w8bdgNoLXD+E
 kZEOE8Cc8M5I6MD0gYA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 phishscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070027

On embedded devices, it is common for factory provisioning to store
device-specific information, such as Ethernet or WiFi MAC addresses,
in a dedicated area of an eMMC partition. This avoids the need for
and additional EEPROM/OTP and leverages the persistence of eMMC.

One example is the Arduino UNO-Q, where the WiFi MAC address and the
Bluetooth Device address are stored in the eMMC Boot1 partition.

Until now, accessing this information required a custom bootloader
to read the data and inject it into the Device Tree before handing
control over to the kernel. This approach is fragile and leads to
device-specific workarounds.

Rather than adding a new NVMEM provider specifically to the eMMC
subsystem, the new support operates at the block layer, allowing any
block device to behave like other non-volatile memories such as EEPROM
or OTP.

This series builds on earlier work by Daniel Golle that enables block
devices to act as NVMEM providers:
https://lore.kernel.org/all/6061aa4201030b9bb2f8d03ef32a564fdb786ed1.1709667858.git.daniel@makrotopia.org/

Note that this is currently limited to MMC-backed block devices, as
only the MMC core associates a firmware node with the block device
(add_disk_fwnode). This can be easily extended in the future to
support additional block drivers.

Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
Changes in v15:
- block/blk-nvmem: initialize the block size of the block device before
  reading through its page cache. A block device that was never opened
  still has the block size its inode was created with, which does not
  necessarily divide the size of the device, and the read of the last
  block failed with -EIO after running past the end of it (sashiko)
- block/genhd: unregister the NVMEM device of the whole disk once the
  disk is marked dead, instead of before the freeze. nvmem_unregister()
  could otherwise wait for a reader that is itself waiting for an
  unfreeze that only happens after disk->open_mutex is released (sashiko)
- block/bdev: test bd_nvmem under disk->open_mutex, the lock it is
  published under, rather than before claiming the block device, so that
  an exclusive opener cannot race the NVMEM registration. bd_nvmem is now
  only ever accessed under that mutex, so the READ_ONCE()/WRITE_ONCE()
  pairs are gone (sashiko)
- block/blk-nvmem: flag the firmware node of the block device as
  initialized without a driver while it provides NVMEM cells. The block
  device owns that node but never binds a driver to it, which left
  fw_devlink waiting for one on behalf of the cell consumers (sashiko)
- Link to v14: https://lore.kernel.org/r/20261201-block-as-nvmem-v14-0-3a07f4ff246c@oss.qualcomm.com

Changes in v14:
- block/blk-nvmem: read through the block device page cache instead of
  opening the device, so that a read never takes disk->open_mutex. This
  also drops the per-read BLK_OPEN_EXCL open, whose only purpose was to
  keep other exclusive openers away (moved to bdev_open).
- block/blk-nvmem: with that out of the way, register and unregister the
  NVMEM device synchronously again. The v13 ordered workqueue is gone,
  and so is the window in which the NVMEM device outlived the block
  device it is a child of (sashiko)
- block/bdev: refuse exclusive openers of a block device that provides
  NVMEM cells, which is what the per-read exclusive open was really
  meant to achieve. Plain openers are unaffected (Christoph)
- Link to v13: https://lore.kernel.org/r/20261123-block-as-nvmem-v13-0-96ffe1f59332@oss.qualcomm.com

Changes in v13:
- block/blk-nvmem: defer the NVMEM registration and removal to an ordered
  workqueue, fixing the self-deadlock on disk->open_mutex when a layout
  driver reads the device from nvmem_register(), and the ABBA deadlock
  between disk->open_mutex and nvmem->srcu in nvmem_unregister() (sashiko)
- block/blk-nvmem: use bdev_fput() to yield the exclusive claim
  synchronously instead of deferring it through fput() (sashiko)
- block/blk-nvmem: sample the block device size when queuing the
  registration, so that the validated value is the one handed to the
  NVMEM core
- Link to v12: https://lore.kernel.org/r/20261102-block-as-nvmem-v12-0-f4a2a681087d@oss.qualcomm.com

Changes in v12:
- Simplify the series and remove consumer changes (BT/Net) that will be
  submitted separately.
- Link to v11: https://lore.kernel.org/r/20261015-block-as-nvmem-v11-0-f890ac74f87d@oss.qualcomm.com

Changes in v11:
- Rebase on linux-next + resend
- Link to v10: https://lore.kernel.org/r/20260806-block-as-nvmem-v10-0-be598b2a5606@oss.qualcomm.com

Changes in v10:
- block/blk-nvmem: simplify read error handling (Christoph)
- block/blk-nvmem: verify dev_t wasn't reassigned before reading (sashiko)
- block/blk-nvmem: drop __free() cleanup for explicit of_node_put() (Christoph)
- block/blk-nvmem: init static nvmem_config fields at declaration (Christoph)
- block/partitions/of: fix fwnode ref leak on skip/abort/error paths (sashiko)
- Link to v9: https://lore.kernel.org/r/20260730-block-as-nvmem-v9-0-f72935817dbf@oss.qualcomm.com

Changes in v9:
- Add nvmem support for partition blocks, not only disk (Christoph)
- Prevent concurrent exclusive access to the block device on read (Christoph)
- Add comment about nvmem being a side channel for block device access (Christoph)
- Link to v8: https://lore.kernel.org/r/20260703-block-as-nvmem-v8-0-98ae32bfc49a@oss.qualcomm.com

Changes in v8:
- block: Fix bdev->bd_nvmem on registering failure (sashiko)
- net: of_net: of_get_nvmem_eui48() now also rejects all-ones cells (sashiko)
- Bluetooth: mgmt: account for HCI_QUIRK_USE_BDADDR_NVMEM in
  is_configured() and get_missing_options() (sashiko)
- Reword blk-nvmem KCONFIG help text to satisfy checkpatch
- Link to v7: https://lore.kernel.org/r/20260701-block-as-nvmem-v7-0-3fe8205ef0a8@oss.qualcomm.com

Changes in v7:
- Rework bindings/dts so that the eMMC boot partition can be a nvmem fixed-layout
  and not a child of fixed-partition. (Rob)
- Add Support for fixed-layout as the nvmem device node itself
- Remove "block: partitions: of: Skip child nodes without reg property"
  This is no more required in this series and will be submitted separately (Rob)
- Add missing linux/cleanup.h and linux/device.h includes (Bartosz)
- simplify nvmem_register() error path using dev_err_probe() (Bartosz)
- nvmem_device forward declaration to blk_types.h (Bartosz)
- Add hci_dev_get_bd_addr_from_nvmem() kernel-doc for return value (Piotr)
- Link to v6: https://lore.kernel.org/r/20260629-block-as-nvmem-v6-0-f02513dcd46d@oss.qualcomm.com

Changes in v6:
- blk_nvmem_add() returns int, error properly propagated (Bartosz)
- Redundant if (bdev->bd_nvmem) guard removed in blk_nvmem_del() (Bartosz)
- Size guard changed from UINT_MAX → INT_MAX to avoid signed overflow in config.size (sashiko)
- BLK_OPEN_RESTRICT_WRITES removed from blk_nvmem_reg_read() (sashiko)
- Link to v5: https://lore.kernel.org/r/20260612-block-as-nvmem-v5-0-95e0b30fff90@oss.qualcomm.com

Changes in v5:
- Fixed ath10k binding issue + extended commit message (Krzysztof)
- Moved blk-nvmem handling to block core instead of a class_interface
  This allows correct/robust integration with block device life cycle (Bartosz).
- block: partitions: of: Skip child nodes without reg property (sashiko)
- Link to v4: https://lore.kernel.org/r/20260609-block-as-nvmem-v4-0-45712e6b22c6@oss.qualcomm.com

Changes in v4:
- Fix squash issue (dts commit incorrectly squashed) (Konrad)
- Use devres for nvmem resources (Bartosz)
- use __free() destructor helper when possible (Bartosz)
- Fix value return checking for bdev_file_open_by_dev
- Link to v3: https://lore.kernel.org/r/20260608-block-as-nvmem-v3-0-82681f50aa35@oss.qualcomm.com

Changes in v3:
- Fixed missing 'fixed-partitions' compatible in partition (Rob)
- Fixed clashing nvmem cells, document calibration along mac (Sashiko)
- Remove workaround to handle dangling nvmem references after
  unregistering, this is a generic nvmem framework issue handled
  in Bartosz's series:
   https://lore.kernel.org/all/20260429-nvmem-unbind-v3-0-2a694f95395b@oss.qualcomm.com/
- Validate mac (is_valid_ether_addr) before copying to output buffer
- Link to v2: https://lore.kernel.org/r/20260507-block-as-nvmem-v2-0-bf17edd5134e@oss.qualcomm.com

Changes in v2:
- Fix example nvmem-layout cells to use compatible = "mac-base"
- Squash WiFi MAC and Bluetooth BD address consumer patches into the nvmem layout patch
- Fix possible use-after-free in blk-nvmem: bnv (nvmem priv) linked to nvmem lifetime
- Simplify nvmem-cell-names from items: - const: to plain const:
- Factor out common NVMEM EUI-48 retrieval logic
- Reorder changes
- Link to v1: https://lore.kernel.org/r/20260428-block-as-nvmem-v1-0-6ad23e75190a@oss.qualcomm.com

---
Loic Poulain (2):
      block: partitions: of: Attach partition fwnode to the block device
      block: implement NVMEM provider

 MAINTAINERS               |   1 +
 block/Kconfig             |  11 ++++
 block/Makefile            |   1 +
 block/bdev.c              |  16 ++++++
 block/blk-nvmem.c         | 138 ++++++++++++++++++++++++++++++++++++++++++++++
 block/blk.h               |  21 +++++++
 block/genhd.c             |   5 ++
 block/partitions/check.h  |   1 +
 block/partitions/core.c   |  25 ++++++++-
 block/partitions/of.c     |   3 +
 include/linux/blk_types.h |   4 ++
 11 files changed, 223 insertions(+), 3 deletions(-)
---
base-commit: 909ef7a9a30fa139e69e555e3606680f5cca7726
change-id: 20260428-block-as-nvmem-4b308e8bda9a

Best regards,
-- 
Loic Poulain <loic.poulain@oss.qualcomm.com>

