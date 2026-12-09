Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796791714;
	b=ONmzK/W6RQagmKIYVnBAdR1htzDnzMQEC4dzTYlbjQZ2KoI7yz0xNogMi49VvuSiEUQf
	 z+ndW72VhQBYN8x8L3vqltngRu3GtCbOdiN7JjtwzTFv+vI18HI/qq3ARwtprBa2qiyeG
	 WQK+8HEJehfgVyJDRwvarzJ0dhxN5ktKHfCWALCHjFFHBP6qq29UYtmmHTPOahCzC2F0V
	 p54eYgBKiYwmoAUYBL9ObONuhpX55X8ydkq+Iq9SywEnqyEtJazF0F2/kM8bvChKahjfU
	 GSjbH2cidR1/YWXPhGw8XhwOacUY+LKZvPzw8yfdcuRF8MBIilQjtN3fbUfEWV1xADw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796791714;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=U6ao8Pkfi74djfllWFvFbxZYr3pHDLJcUzfj8GDuC/k=;
	b=FHeHNNFDt5l9lXexGG0NwsOlJYxSA/+XNfeqkf8cvJ1sZwHNfvmkbhvKDIul0Aczkq0l
	 nQVMppfLJbCQ5Eo/bmIJvP1lxFc4t05MuFOOPkIoElw70kAYcfS9StYW7ExMZjLQoay0B
	 OvM1pMWglX7kPnDSAS3X7CpCKrcN9m1BGHCUvjvFufl8+Fnw4KAEZ/zIaKNvQUWz95etC
	 XeuG//X5BK7gKd+pKLF0CoNOaQTK8FerEMdU8oEswimS908Nz4482DDOGbL4iwlRpL4ZJ
	 yJMBywIE79Eu0b1Sxm+RoTzgtj1ASf42Ih2ytTx1RT8yVj1L2RPMCtCSeoewU18O7Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VdqfdEzR;
	arc=none smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69A9A606A31D
	for <linux-block@vger.kernel.org>; Wed,  9 Dec 2026 04:48:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69A9A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VdqfdEzR
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-716c0217635so782681eaf.0
        for <linux-block@vger.kernel.org>; Tue, 08 Dec 2026 20:48:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796791713; x=1797396513; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=U6ao8Pkfi74djfllWFvFbxZYr3pHDLJcUzfj8GDuC/k=;
        b=VdqfdEzRhw614w64CwJhVKjv+6I7QJnJOx+tassUfOLa2Qe0AAVIRvfGYjlRi/QQIv
         G+u6lK35nF5wmdG6LnVordH65jN1tA7V/LqW9wGEKl6np8V4NGOqeomH40M8pWynrW9Y
         n5ZobZm/Is0yd8dXg9Q+F06U45zd395eqhkWgaWRrpszGrmsQwcrs1pHmtZUYlZgcp/2
         ORdIQMPRxA1HIUe2rGrdmCMVGsu/KVeFnR0pk85P+xquRMZjxoiYEWJwnPG1o6HXCXhA
         6CyVBpBuUCjWHGHVQFMPcPzCUO+20SLySURbfVjP5Fy81eTHBizglpSQIgXg6k3A3CDs
         PvvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796791713; x=1797396513;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U6ao8Pkfi74djfllWFvFbxZYr3pHDLJcUzfj8GDuC/k=;
        b=u+AbmwPShQB8y5Uww54BeWDdojfcBvZLSHa2/9GW/zLrZ4HPSpDmKnueY8Pp6FHq7v
         AnXrFzLmr/AXZfCXQp5tQYtXYt9sgUX2w04YmnTPIbjkBuLrFXdIU1X3bRCNiLNAlqlT
         au/tXiL7Q4eTzftSgHKvJzsZJKSGsa7oWmgqRzcvDXj5DmrvJfQp5ojZ7RZK97rRMnLh
         mOc44Zwl3aDO/ONGlUzoKBjEWY9qRwgOsRZsQ4vEn+GmCqh1RJFnUwvMxhYGjF9zZ/9t
         cA3x/GNPUPm01RZuNLUyH8p4emvxpv1ZFvh5jdpJb9ZCtANK0cEBQwqT7leq07Xao5BZ
         C3zA==
X-Forwarded-Encrypted: i=1; AL+hErHVbmXAttDu5CVOTJQhNgPiv5atlA/GzzvWXXeS+spvfFVxOR6yVT9/4JFcazy5ZVSHeoPlqfcYzejfcQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/HOl6CaHQDf787lTYWT7CQ+MtPKJFbLCRrwkwZF7SAa04xfZ6H
	AIhM9VAr2BirfjT7eC5vObi5qj9FoL53vG63y+fBXJFFDp8BAG2ZTFjZ
X-Gm-Gg: AZFdTZe95472SWafyojJx5W1/4VEUSMIP28CsFWG4GUNSoioL+tsd+o2n2BE4q/y7LD
	K4D7v+7RCOicaF9OYDU5hjuko1513WOaNuLCfMszoQVNVqHgIyntV3ZlqfTJ+h0kR5jXwaMFn40
	6JgBfP+lQ90bju96dZS7f/o50sjppUF36TsKB2eDs48t8VPntDbusGToeUiOvo8Yc+14oV7ZxBZ
	5TIRzcSdT4xsg4AQM/Dgep43IVcsx34MCIW2zE01VcGl1J66w0seKv2yq03yjyksPiOAqkA6P74
	EsUPcbCUKh4u+DiGUckCsqKdmuQgwPSyQR4+7pDtL+3ZmBz7VouYBw8uEQmn9j9cW+4V0YOGXzx
	0uyitTx/2QEsuzXDzlXQmS0Fs11RAEWv0TIeZe7QLitCmk7ftfoGRdmEx1uEete2EYmh8RnzHDz
	JhynIvo6RHVSWXcV4E8UEyHY1gSlHStVBJ/ktMTzvj1kotdrK0wEGozjo+6zc7YGWyCv9zfoAFH
	3Sd4l3Cnk2fJj+9n9XlGXARTJXt2qYbzJ0mbR9NavwUy2bc2EOLbcLQFYEetgJBBPH19KlOOvFW
	+DMF66aX51ggykfgxuse7NbVSKjsLIfJfBwgBDAUqQw9Y+iwgk+adIN2sIoTE4NgQt9tOik6tso
	bCokVzjSvJuUaJVsGUg8B/QRLoUY18g6+5hc8w0ksUbF4cq6+jr8v/fqvmg==
X-Received: by 2002:a05:6820:2907:b0:6f5:a844:b12 with SMTP id 006d021491bc7-71c1b0b712amr3015075eaf.57.1796791713342;
        Tue, 08 Dec 2026 20:48:33 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c064da7esm1266725fac.9.2026.12.08.20.48.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 20:48:32 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: Ming Lei <ming.lei@clyso.com>,
	linux-block@vger.kernel.org,
	Caleb Sander Mateos <csander@purestorage.com>,
	Yoav Cohen <yoav@nvidia.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org
Subject: [PATCH V2 0/4] ublk: support logical block size bigger than PAGE_SIZE
Date: Wed,  9 Dec 2026 05:48:14 +0100
Message-ID: <20261209044821.1293652-1-tom.leiming@gmail.com>
X-Mailer: git-send-email 2.56.1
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

From: Ming Lei <ming.lei@clyso.com>

Hi Jens,

The block layer has supported logical block size bigger than PAGE_SIZE
since v6.15, up to 64K if the kernel is built with transparent hugepage,
but ublk still rejects logical_bs_shift > PAGE_SHIFT.

Patches 1-2 are Yoav's "ublk: honor rq_affinity on request completion"
V4[1], which takes feature bit 21 and hasn't landed yet. They are
included here so that both feature flags are allocated in order. Patch 1
is rebased over the short completion fixes and the quiesce cancel
change, without any change to the lines it adds or removes.

Patch 3 follows the block layer limit, makes sure that max_sectors
covers both one page and one logical block, and adds the read-only
feature flag UBLK_F_LARGE_BLOCK_SIZE so that userspace can tell if the
limit is followed before setting parameters.

Patch 4 covers the logical block size limits in the SET_PARAMS selftest,
and teaches 'kublk features' about the new flag.

The series is on top of "ublk: fix completion of short READ/WRITE" V4.

V2:
	- include Yoav's rq_affinity patches and move
	  UBLK_F_LARGE_BLOCK_SIZE to bit 22, since bit 21 is used by
	  UBLK_F_SUPPORT_RQ_AFFINITY (Caleb Sander Mateos)
	- fold the two max_sectors checks into one in patch 3 (Caleb
	  Sander Mateos). The PAGE_SECTORS floor can't be dropped:
	  logical_bs_shift may be as small as 9, and then max_sectors
	  less than PAGE_SECTORS triggers the WARN_ON_ONCE() on
	  max_hw_sectors in blk_validate_limits()
	- cover max_sectors smaller than one page in patch 4

V1: https://lore.kernel.org/linux-block/20261208102350.744321-1-tom.leiming@gmail.com/

[1] https://lore.kernel.org/linux-block/20261028131829.45803-1-yoav@nvidia.com/

Thanks,
Ming

Ming Lei (2):
  ublk: allow logical block size up to BLK_MAX_BLOCK_SIZE
  selftests: ublk: cover logical block size limits in SET_PARAMS

Yoav Cohen (2):
  ublk: honor rq_affinity on request completion
  selftests: ublk: add rq_affinity test

 drivers/block/ublk_drv.c                      | 87 +++++++++++++++----
 include/uapi/linux/ublk_cmd.h                 | 18 ++++
 tools/testing/selftests/ublk/Makefile         |  1 +
 tools/testing/selftests/ublk/kublk.c          |  7 +-
 .../testing/selftests/ublk/test_generic_19.sh | 49 +++++++++++
 .../testing/selftests/ublk/test_params_01.sh  | 27 ++++++
 6 files changed, 173 insertions(+), 16 deletions(-)
 create mode 100755 tools/testing/selftests/ublk/test_generic_19.sh


base-commit: 537338f3ca7edc90776bd6d48cb4b38dc3da7aee
prerequisite-patch-id: 46482a779de204cd0fe467f09e49cffcdf10364e
prerequisite-patch-id: 5f94901c47a7222350bcb64862a84b0f1de7b966
prerequisite-patch-id: c94841b21d9fd1e78dd4c6a1fd8fc7a74bf8dab6
prerequisite-patch-id: 182ae5059fed7a64089dff8ea56cc6d41a466b48
prerequisite-patch-id: 8da03edddb06ad0bcdf478c3c9dfe6eaae0566cd
-- 
2.56.1

