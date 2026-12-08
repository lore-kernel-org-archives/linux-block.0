Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725445;
	b=dvzydmhppRbzK/v07dh024bVYRMvnbhvOSl+t24VIIvvHKzKrsx/fzL8BpU2Hm/Kq1Jc
	 YX73zxevxobgSQarQtZNP/OqjK41E1Fv5/e6JxKW/7wWMyrnhUea+/RmamvPINNYhr+SD
	 mL3ntPNaDPh59tMTqetCE3sxLdZtrn4hAMCpop08ebnEdTXWZVNzuS19srEY5r7IOALB/
	 /nPoCucadwevfAeAp1baMkI3vex7L7Gj0o8jUjIGyBuP+lUSPayuOEGbdtIXNAo6x9crQ
	 0xiM+ZFxCNgQIeOu8nSkg/CYAN7rDH7SHRtlRap1ez6eBxXckup07alsS7hB79D8dxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725445;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=joouGSakZzTO+fjjs/9KfLkKWAIhLxLYaV5AIzz7wGU=;
	b=mvQ6YIT9NAOCsvuZ/A4khC9fFOOmZOtTb0bxIJ3CnkniBwJpqAUJWdL0w2+FmkzSDI9X
	 l/o2sDhNkG8VQUdj9ssAxvdZ6XlgGW5nT6wOAl/ncF7A8eMpHbPXEYhMOGVLBEFkRVG4N
	 e87ft86Y9n0o/GfncQMUqKAYvzOLx1q8CsrJav6h9hCwAN1PrB8psckqIp5fM+Yfumppl
	 UfvC4KHTq8nglUus/z2DC9YBDTnmmtW7/SKGXFjilSWf22Cs+iBGo4E7cfV2lRbdi4ffj
	 Le2ZrCeTbq/KmywN86YKZqjQGbog3aeFECVIG9sz3b68IgHe6+6kRdZh+ZoCIo0Zajg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="f/kHQVZT";
	arc=none smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4138606A31D
	for <linux-block@vger.kernel.org>; Tue,  8 Dec 2026 10:24:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4138606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f/kHQVZT
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-71ad099391dso283466eaf.3
        for <linux-block@vger.kernel.org>; Tue, 08 Dec 2026 02:24:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796725444; x=1797330244; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=joouGSakZzTO+fjjs/9KfLkKWAIhLxLYaV5AIzz7wGU=;
        b=f/kHQVZTQsrzu7nZq6XXl1rPlKr+mWtKrDweTKA8K3I729FnI8yvclcC+TwhyLAc8C
         kLRoujqhgraQe8iPBMf5SaxYq9ENfxBGI81b3Inm5xgWXmhCM6LY88NAv3M/JyrU8YRP
         lLcw8VPoN3tv+sNjuRoDnPfCf9RhrUoc+b9+OmONJpNm7xvSqYNLPB/x8Sbw4frX7Bm6
         KcM79vf8zE7C/s9NX+lr4AeGuGhTxl76tmy/mihBgxlYpvFTP1W87coa5yDHQTeF26AK
         DpEzign9UdFMfs//xOrH2WWp59VvFDGSpQedGEHddEJfWBFP09dcA1CM+Ie+wCy66nKh
         D5EA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796725444; x=1797330244;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=joouGSakZzTO+fjjs/9KfLkKWAIhLxLYaV5AIzz7wGU=;
        b=htMZte7W52H+qqopPYBZx1efE5dATRCCCAJ3isVBbosHxbwV/WYNSxNebeJjNWJmXV
         prBebr4/zRU/r83z+vrNik2XEpUd2udYC7dG+EaJhR65JMNK0GQccg1fyWtCKpH6eUNZ
         QLnzZ4o1nV5VmgU0TfamQJzplP97euVw9a73GVRocllLfreMn2k3oiuRPB8N3cRRzlPQ
         yEyXZ1VJL4O0u07FuxD32mxuZ6Sriv4WuF3JBjFTmzCho3BRN2cIk5B6P1yuRNHf/YW3
         uI78DgqkvAJ0Kzx9KnkMhAtOMoXZvklYnMQhBd8f1/6tos88bAyEmnur+Y536RS4hRQ0
         k3sA==
X-Forwarded-Encrypted: i=1; AL+hErEwOVVAg13tXYYtnrNDETZPYKAJlVhUFk/3nRWiPgZXqdcYIY/Y45zXySbxQIUFoE9UH+qWJ9iu0LvzGw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8/QaWmqk/IVwkSRu774iaqOcg3Vc2aTlp+Kcw2T5waU80VSoOG
	zuTNu5fEyqo/eRu7LCtGhWN6PTi2py1vCSTGKAGrRwz0gRh80uqk6ENX
X-Gm-Gg: AZFdTZdlNCpoGDlgUlsLFrAx7W6ERh/K0d87D6dOz3lFewnokK4oxyA60vWaj7Z6BZW
	Po8h9Vo+PguMSnqMkjzQIAa8+JyRe/sxEqlI2ylSYKnGsKXmq/f41Im3d2pMjfwFlLNFtVPTMnG
	vFJfBZ5MQgwGMn1TYzUbRDnUqvl6wyXHWzb0SGwmnpBGbEkzMs2gUpmJF9716dOf7iLOa5OuNX9
	q/kCff2lhXFuGPlFQjHwqC351TJbqe+kDbO3u10SPjd96bP5WVNxf5HXQtLvUU1CguUQY++1Y+n
	Heeg8l09bc+05szypZuXClwAi1xvYI4yrG5Eui+uU6pnuKKlB0ES90gbpQ/oMvuVnyylAWTWnwg
	O+MUa6X2h8F7T2hxyxyvAw/d8N1jjSpKaNboXUWLHJmBJA3IEBDXsk/xx5ejLpG8lH2QdV1U8hd
	x46VGyFWUabgB8KBAsq1OoETAxhmnsoMm8s0+qGg7ctih2F1pnYmXuMbiL2Hx/UpAGvgp4ItVP8
	g6NDh7zRKvpcHbbV+GSd8HuID0hKoZpkDlw/DJvfXq+1rQLX95KaLT2T0m1t2YXRxB3Dt471enH
	ymQbo86ZeM7r0Z9J7Ivs/XMD7mX5n4WNO4sjYd3H+exSH5YFDzUUVeYWg0gGaTLuqyk460wgsgD
	Z1AIhoXFREiHe4/W0sxtsukONjlMiqzeHkVlM03Fz7OAsbzCuYC/AAyydDw==
X-Received: by 2002:a05:6820:81e:b0:71b:7e60:c346 with SMTP id 006d021491bc7-71bf22c8332mr11308170eaf.70.1796725443693;
        Tue, 08 Dec 2026 02:24:03 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4e3c097ada5sm9221935fac.12.2026.12.08.02.24.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:24:03 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org
Cc: Ming Lei <tom.leiming@gmail.com>,
	Caleb Sander Mateos <csander@purestorage.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org
Subject: [PATCH 2/2] selftests: ublk: cover logical block size limits in SET_PARAMS
Date: Tue,  8 Dec 2026 11:23:48 +0100
Message-ID: <20261208102350.744321-3-tom.leiming@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208102350.744321-1-tom.leiming@gmail.com>
References: <20261208102350.744321-1-tom.leiming@gmail.com>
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
one logical block, and that a 64K logical block is accepted when the
kernel supports it (THP enabled, or 64K pages).

Also teach 'kublk features' about UBLK_F_LARGE_BLOCK_SIZE.

Signed-off-by: Ming Lei <tom.leiming@gmail.com>
---
 tools/testing/selftests/ublk/kublk.c          |  1 +
 .../testing/selftests/ublk/test_params_01.sh  | 23 +++++++++++++++++++
 2 files changed, 24 insertions(+)

diff --git a/tools/testing/selftests/ublk/kublk.c b/tools/testing/selftests/ublk/kublk.c
index 115f25351d30..b366b7092e8e 100644
--- a/tools/testing/selftests/ublk/kublk.c
+++ b/tools/testing/selftests/ublk/kublk.c
@@ -1812,6 +1812,7 @@ static int cmd_dev_get_features(void)
 		FEAT_NAME(UBLK_F_NO_AUTO_PART_SCAN),
 		FEAT_NAME(UBLK_F_SHMEM_ZC),
 		FEAT_NAME(UBLK_F_IO_DESC_SIZE),
+		FEAT_NAME(UBLK_F_LARGE_BLOCK_SIZE),
 	};
 	struct ublk_dev *dev;
 	__u64 features = 0;
diff --git a/tools/testing/selftests/ublk/test_params_01.sh b/tools/testing/selftests/ublk/test_params_01.sh
index 928e72b1035d..aa7da271d6f2 100755
--- a/tools/testing/selftests/ublk/test_params_01.sh
+++ b/tools/testing/selftests/ublk/test_params_01.sh
@@ -79,6 +79,29 @@ run_set_params_failure "too large max sectors" \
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

