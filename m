Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796196434;
	b=xJLLhCVFU+uq1FquUpAc5fSLziPNZ6PYRxTw2CVun6s/qocXBYzMA3udPcLuAK/yQAVL
	 mrTxYs88dp/N7pj757PTw75EZT07NGU5l+fKO2v6m4lyZqKTALSKdZb0Lmn+euYr810ra
	 vL1mLHDlB9m7f93c8vWsfQiW2prZyM7JrSDLZYyPVOCpiTfkphLd2b/9naTblVjBeOnUQ
	 3WH7X1QVeDyeiRZB9btuZ+vh7eluwTGM0HTD+zcgekTOJpvmGVfI1Aan8Oj/1FO5hNMSh
	 ti0gHny/kr39tl+X0IUxKWzj4CHlX5WkDmN6cgkBiJ3ZD558xHs/rgCONgFVQSGHA0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796196434;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EuGc4SEEbFjpqYgbz5oWASdETOlzHcZ1t7B8We9ReeY=;
	b=JWHyWKtd23dJQub5OKGj3hJIupTKJRAdbzO+j7gVic/lsETlkWNCI3yb7qYRO/FvifIn
	 QVSLMZ/fwSCGDcw+9nv1hpARWC7y/Kz+iCS5yqeNTXOrogfs6MnRURz2zpXNLe8CX88dL
	 +W2dbyg7HQuDLfZAbQ/xFimn3rGS/Ywwd15B7+uh20l7K/el0Oped3euF3U54RX9G3ylC
	 sZd2ZC0/98CQ5NTMcJnlPfQMeQKQdqeEJY55ZdKW2UhqZbElGVUjE/CN5DPa5Zc5FtJ75
	 MJz3zRutITCwEw2dMuJiZjQ3k2O9nzjMBpYJOQE/npXPbSgZ+7O15dLfCkYOpN1GtJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=phlNMDen;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADAB8606A322
	for <linux-block@vger.kernel.org>; Wed,  2 Dec 2026 07:27:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADAB8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=phlNMDen
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-847ac7ccd85so7079596a34.3
        for <linux-block@vger.kernel.org>; Tue, 01 Dec 2026 23:27:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796196432; x=1796801232; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EuGc4SEEbFjpqYgbz5oWASdETOlzHcZ1t7B8We9ReeY=;
        b=phlNMDenvZ2JMdNVyNj4jdUOYr5JCCt3ldgEZ4QUkiB/+hW0mj+NZGR9u71aqMWlnK
         jwUx8pZ0Mi8MVUx+GcxOxbeyzb9Sw7FREtDuR06uemRbJzDBYZADobX3nGvFd370pern
         ZCspF0fr4vMThrQX22gxBtfd5UZ6hBFZu4UUf/cG8gXbYsqi2frJZxMoi9bJpvHYGss+
         YFUFTciz7VZ47pKL/6um3pjGEGLjbMr/3Ie38Q33d4Ddp5Lza/R2c7nWGE+3RBPTj3g/
         JyyY+VRijZXAfJiZ4XFLgXukzUri2ovUKgoedzYYFTvI7yzAh4HD/mM8kON+8qrYDeqA
         GR6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796196432; x=1796801232;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EuGc4SEEbFjpqYgbz5oWASdETOlzHcZ1t7B8We9ReeY=;
        b=n5OMtqqkDk+iNDZxZ103Up/GTt8DpAXdXL0YG83X/abqxkPYgdLrBxnDXd9vOs+r05
         7iiVrMz5j+RfinNLhUUZIJzXmR2u9+7mZERmhEe5w2iG5xgkOF1xd0FjYZh+aJkV28hi
         G474eTnZlSbsdFtMOvax+07KfEgX+fmSgWlUm4TaABHF5xFV6E5IkOntqc6Ch4yVGIOF
         WnU+HBqzYdYNFDzrTXWs+wnpCtCHzyReNCr/MnZogyHdqniuAfa/uRAck1E41d0U0Ig4
         SkOnw140x9yk9drNfi373G2ou2Xn/YTGd3BXuPZdY4h6OyngVKROkvwLiqJXiGPSFhS7
         jb+w==
X-Forwarded-Encrypted: i=1; AL+hErEVcLTK+NPnZjlHkjL/LrdlATYU5azKnjz4ZjWuJA88cvVKjzEmaOyGvk0x+ljgqJ0IvfplflF+vMibJw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/pnLLtAyjVUdVUzPWsW58EAHUxtd4lk0VTN/t+pWXybRIr6M/L
	AICGBlJFuB9ccGL193AfqMM9WhX9LNmdpwcOjTi4hViVM+pZ3NMFpZD7
X-Gm-Gg: AZFdTZdUoMi3PgmyNgzgSaVLjLNKJ4xKpj55STviXSuySkzmtMLUZdppSn2W9etO1zT
	3rQxOj/7SoL4ima6RQtOT2cFQ8HfvEE3X8HmI1OB7iaVVM9+1meLdDacnc7xnpzWcC0i8Ej/tSH
	SbP+Fog1oSKF842OTaAF8djC3nm1X6Y1Yq5gLeBVYRJDf976iltmGPAaC1Z7UVRp+jCO4mItOnZ
	c30ssq2PIe+QTA6n98Da6juqQT8Z2KZBvGAOXaPNlzGbFcT/qt5pAezjwfsud/zkeJnUjd//zmb
	216cXf6YNvYHlviartbX11JRyuMI6vWcraT/xCx9uUDk6XMtdZSeqobtzZ9bQh2jiCpCwvzFj8i
	JstcQpxbYDQ6iy5+GGnWFN03t5DxR8ZfGpXM1mB/1QBB0aQ2D5mOhGaGNZSpwlsldo7JWNtWWuC
	xKlTHjaiKz+N4TbFESbYSNSmFSHPa7pc+1Cmzgb4cyeVenGeItPf7GC4avTWbMO5+JjSAN2TwC1
	Fbt/jCqu0IAMn64tZgBOxuzajAeCyniTI3oH9I5rQEMQok0euUgH0wK6egJhFjOkU6yfMlw27n1
	XSJCTifqVYIMLDJJpAYT9edrD9wwCG/av/qZDX/h2zg/9Q4Tczxky14TTW3MtacZppvfoXbKK/f
	QyF9MxsSJmmkkAKUNGt7QQGBWzNqNqPKIgbYTg2yCm+44w1csfjALJ/5BnA==
X-Received: by 2002:a05:6830:4490:b0:862:88c6:1843 with SMTP id 46e09a7af769-8631598542amr40269887a34.19.1796196432617;
        Tue, 01 Dec 2026 23:27:12 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168bdaf7sm29355597a34.5.2026.12.01.23.27.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:27:12 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org
Cc: Ming Lei <tom.leiming@gmail.com>,
	Caleb Sander Mateos <csander@purestorage.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org
Subject: [PATCH v3 0/5] ublk: fix completion of short READ/WRITE
Date: Wed,  2 Dec 2026 01:26:58 -0600
Message-ID: <20261202072705.1288588-1-tom.leiming@gmail.com>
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

Hi Jens,

Since commit a8a79eba22dc ("ublk: lift checks out of
ublk_{,un}map_io()"), a short result from the ublk server is ignored for
WRITE, and for READ on user copy, zero copy, auto buffer registration
and shmem zero copy devices: the request is completed in full.

Patch 1 fixes the kublk stripe target to commit the full length.

Patch 2 fails READ/WRITE with an invalid result, so that partial
completion is safe.

Patch 3 completes a short READ/WRITE by io->res again and requeues the
rest.

Patch 4 fails a short zone append.

Patch 5 adds a selftest covering short write and short read.

V3:
	- avoid the goto by moving the copy back into the if block, and
	  reword the comment in patch 3 (Caleb Sander Mateos)
	- document why the short zone append check is needed in patch 4
	  (Caleb Sander Mateos)
	- add Reviewed-by and Tested-by

V2:
	- move the stripe selftest fix to the front (Caleb Sander Mateos)
	- check the unlikely short result first in patch 2 (Caleb Sander
	  Mateos)
	- add Reviewed-by

Thanks,
Ming

Ming Lei (5):
  selftests: ublk: complete a striped request with its full length
  ublk: fail READ/WRITE if the result from the server is invalid
  ublk: don't complete a short request in full
  ublk: fail a short zone append
  selftests: ublk: test that a short request isn't completed in full

 drivers/block/ublk_drv.c                     |  68 +++--
 tools/testing/selftests/ublk/Makefile        |   1 +
 tools/testing/selftests/ublk/stripe.c        |   5 +-
 tools/testing/selftests/ublk/test_loop_09.sh | 294 +++++++++++++++++++
 4 files changed, 347 insertions(+), 21 deletions(-)
 create mode 100755 tools/testing/selftests/ublk/test_loop_09.sh


base-commit: 5f22fb20497f4983094131f00a734362300d22d2
-- 
2.56.1

