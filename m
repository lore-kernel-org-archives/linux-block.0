Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796791731;
	b=VbdxxKjxBnMqH+M9Z1J7fvpsrglrOD72W08v92ToK1Id+7nkpJ98Bmmqv+URnTEAbRAq
	 wZlMEMfNaIXi7b5mKk20I2/cghL+0JcZuOEJyY5ZLrMoY8f4zNwk335DAUNXiaUyQkoc1
	 sFPmHuth1oiOczSMPVLoF0geokETEYAUbsB0kKc3eNXoltpc9VGm4RCBrNYauslJMqVN1
	 IV1B807KtuBb45Gdfr5RfbEywR5qXmsKXu+9fr+C6OUTpseV4+kmXFrM9gF2qzJ19fqGX
	 V3mfEpunbKcjzOa8n3sCnVuA/6aMwzT9hPkHYjNO3zGYPwfeI7DyU1GbeVnAwIhEHVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796791731;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oLWpa/tBOMJv1iRh3bYjfyRyvqgc28kNBHpyCrVw3w4=;
	b=DaLPG6JGd0dEKjY/idHbkA+4xeu7dRzazkKDI2N5iw2rkvI8L8Q+za/+5qHsn5Yv+daO
	 cruEqdJNKdOw1CZC9TXY9dCNr4yVP2rNUniUXgx3dDfsQIFaUAnIJ6QKGFGUAvx/q0H7p
	 BNPCxgSCryNL7+0Syi/DbGUzx0ABBopBDW/usXGYFewbiuI+Ll8xkX24QBTfrFTcxzcX/
	 7A2NqLVyIM/3ucJ+QN4iOB67PPLxLiuPtGTUBEeeJVpCFxnjJtWDyPuGRnmKHtxtVG8Ry
	 7rI3hbEjjpTj/cOAL6j/2qHduHPlfIQz15ecKMNW/YEaoeiFtCo1IWRRUYvsRk5A20g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oBogeyf5;
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35E57606A320
	for <linux-block@vger.kernel.org>; Wed,  9 Dec 2026 04:48:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35E57606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oBogeyf5
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-703be215729so185279eaf.1
        for <linux-block@vger.kernel.org>; Tue, 08 Dec 2026 20:48:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796791730; x=1797396530; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oLWpa/tBOMJv1iRh3bYjfyRyvqgc28kNBHpyCrVw3w4=;
        b=oBogeyf5aN3XweiuAsHr7c2PEQPGa26n33BmOXecAyPEcUR249EF5ImsZar7ZmXMR8
         n7fFVctiFfphzgVTMj47O/vc8iKmrvrGTyjx2926m7H5H563nps1+OJl3cp5A1aVpSiZ
         HzuplHMKYirzQDX7Mexo7kdVn8MZROOfqr46+MOTEvq9QA4OgbGA6Gbp8PHcwqAJeI7R
         7pqFmll3ot4Crj9eR8sHEIDnwW0Bth8SucjsiCG+5U7PnnXfRdWFz0xSV+47CVSCOpP/
         zAVjH8YQEv4M6jF+lndFxNCca1LXNOR3Rkf3NmrA3yZA5MW0hhx2EdxaigGxnIMRGXwI
         n0mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796791730; x=1797396530;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oLWpa/tBOMJv1iRh3bYjfyRyvqgc28kNBHpyCrVw3w4=;
        b=Dx+LgafMmiADIt1MZIuIfkFyvK9pIAbLv4I1VwWgHRYdf17CyjDJQgTbW3rwSiKAT5
         uSkF5OdLn/p+3ELn/DpF3w+0G1oRsEGnFO5nHlmTIDcqxZN6kSdK+LoKLwVvvIDnLOkC
         PVlBiyaupYysdY9gRB3tmXKP28+GPaHOxVJLmsl0VEaN5MobuVIucgFoYKo3OjNk5W2b
         0X/PlNIomtCi1rZ7UogeFuab579thdRXep5GfmErdATHo8302811smww9LBbFfT/Zq3R
         dJ7aMxPGKlCs6FDGJbpcgMQooAfuPlQLOulzqzfrNb9Y4J7Yi1Kvp9AmRwIIrktMNLTs
         T5sA==
X-Forwarded-Encrypted: i=1; AL+hErHfbvmhCik2UvlMc2a9tr2Nk0oyBJBmKe/LW3Zz6pzLK8V3syjPujhj7vwVAjIMVaFcMFWhQJGPb69iow==@vger.kernel.org
X-Gm-Message-State: APuU4Z9Y1ZQYpokB+JUomFLSpWaxzMWgSGWUJED+vPvTzi2groHQL633
	6kcDhDCI/nGVdd4cI6Jr4f7gH4ZnicDITPIRvLFi5arKyL0dAyQqYCMq4cGeMnyIWgY=
X-Gm-Gg: AZFdTZcd/AeYPvU1+cEiP2YWtbKK6g9vVXtu08PF2/mb8Q5PfNkAR67vsQn8c0KwzSz
	iQc3ip941vulqjwRsnDkD919fbkqofhXyP8r8lpx2hqxLgDeFb70Nr1cckNnQ2+Gw5pe2z2wsCu
	S6k9xv2ud0Um/E4gMwMNVicI/vpcjsmgzCMNYof5MvuTAyAo6/tiGMlN+ZB1iG36oN/4jvtyT1R
	WdtgBCBtaX1/3aL5nggFVFwgJ0ACi9tEH8YCzds17r2iLMzRzFxmAHcGPprLEH9ZKkqD8r2AwE+
	9Cy7iWJMOaM9CJ6mICe9yzWfcviNc3QaWdxF1heIPbXOKFyZXf66uGT1cSOgrWUl5pVWVFNcaIc
	P0IvrpO/sagNWG063IMv+P1EqE7cKVpUQcRrzfHyfjx+YX35M1pz5L0UocFedU1G29Z8ontndF/
	/CheXwuAQk6AZ0tBgK3s77qDMSYydMvsawWgX57X+6DfTUmaVgPL7xDwS8qxm+Cxnfp96/jZjNV
	54F0ZHMhneliEtzBJagT/GHmpwy6om0Ad83njqY76DCyb/7N1U2CAMldhZCv1X4EccIq+n9COvW
	XwzqHrLZToQjrX3y+beXIq0JYcvWQi3jDC3/2w5JhWb8BAF4+hNPe2GVhr3qSGcdRx7uKDpmLMj
	qGCdtlcuKUiCZv56i+QMNErXkucdshIMNMyFosHsb1WiddvQEsv2pZ6Iv9w==
X-Received: by 2002:a05:6820:a705:10b0:71b:7d6f:d400 with SMTP id 006d021491bc7-71c299a2d4emr835333eaf.22.1796791730156;
        Tue, 08 Dec 2026 20:48:50 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c064da7esm1266725fac.9.2026.12.08.20.48.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 20:48:49 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: Ming Lei <tom.leiming@gmail.com>,
	linux-block@vger.kernel.org,
	Caleb Sander Mateos <csander@purestorage.com>,
	Yoav Cohen <yoav@nvidia.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org
Subject: [PATCH V2 4/4] selftests: ublk: cover logical block size limits in SET_PARAMS
Date: Wed,  9 Dec 2026 05:48:18 +0100
Message-ID: <20261209044821.1293652-5-tom.leiming@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209044821.1293652-1-tom.leiming@gmail.com>
References: <20261209044821.1293652-1-tom.leiming@gmail.com>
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

Check that SET_PARAMS rejects a logical block smaller than 512 bytes,
one bigger than the block layer limit, and max_sectors smaller than
one page or one logical block, and that a 64K logical block is
accepted when the kernel supports it (THP enabled, or 64K pages).

Also teach 'kublk features' about UBLK_F_LARGE_BLOCK_SIZE.

Signed-off-by: Ming Lei <tom.leiming@gmail.com>
---
 tools/testing/selftests/ublk/kublk.c          |  1 +
 .../testing/selftests/ublk/test_params_01.sh  | 27 +++++++++++++++++++
 2 files changed, 28 insertions(+)

diff --git a/tools/testing/selftests/ublk/kublk.c b/tools/testing/selftests/ublk/kublk.c
index 77cd56ce015b..e6b0d0dc39a0 100644
--- a/tools/testing/selftests/ublk/kublk.c
+++ b/tools/testing/selftests/ublk/kublk.c
@@ -1813,6 +1813,7 @@ static int cmd_dev_get_features(void)
 		FEAT_NAME(UBLK_F_SHMEM_ZC),
 		FEAT_NAME(UBLK_F_IO_DESC_SIZE),
 		FEAT_NAME(UBLK_F_SUPPORT_RQ_AFFINITY),
+		FEAT_NAME(UBLK_F_LARGE_BLOCK_SIZE),
 	};
 	struct ublk_dev *dev;
 	__u64 features = 0;
diff --git a/tools/testing/selftests/ublk/test_params_01.sh b/tools/testing/selftests/ublk/test_params_01.sh
index 928e72b1035d..20a541c8f05b 100755
--- a/tools/testing/selftests/ublk/test_params_01.sh
+++ b/tools/testing/selftests/ublk/test_params_01.sh
@@ -79,6 +79,33 @@ run_set_params_failure "too large max sectors" \
 	--max_sectors 2049 ||
 	ERR_CODE=1
 
+run_set_params_failure "logical block smaller than 512 bytes" \
+	--logical_bs_shift 8 ||
+	ERR_CODE=1
+
+run_set_params_failure "logical block larger than max block size" \
+	--logical_bs_shift 20 --physical_bs_shift 20 ||
+	ERR_CODE=1
+
+run_set_params_failure "max sectors smaller than one page" \
+	--max_sectors 1 ||
+	ERR_CODE=1
+
+run_set_params_failure "max sectors smaller than logical block" \
+	--logical_bs_shift 16 --physical_bs_shift 16 --max_sectors 64 ||
+	ERR_CODE=1
+
+# the limit is 64K with THP, otherwise PAGE_SIZE
+if _have_feature "LARGE_BLOCK_SIZE" &&
+		{ [ -d /sys/kernel/mm/transparent_hugepage ] ||
+		  [ "$(getconf PAGESIZE)" -ge 65536 ]; }; then
+	run_set_params_success "64K logical block size" \
+		--logical_bs_shift 16 --physical_bs_shift 16 ||
+		ERR_CODE=1
+else
+	echo "large block size unsupported, skip 64K logical block size case"
+fi
+
 if _have_feature "ZONED" && _have_feature "USER_COPY"; then
 	run_zoned_set_params_success "valid zoned params" \
 		--param_types basic,zoned ||
-- 
2.56.1

