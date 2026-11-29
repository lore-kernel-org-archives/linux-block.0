Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795996415;
	b=qnBtxIsXN36hFoh93JJr0eXrb1TwnXol2HCXAmeRRYbtL/ACixjKXNThyETtetm/3DvJ
	 TLg/aI4ZwBzenYy/TdC8bznjzU3pad+H8o52s5alcyic9qLD3K09Z7q8u5DKmIrhfHKzV
	 232iB6TjHIm3vUqWzNebGuCg4jWSDHGD41gLbHhlCqjKYUjxTRt7d6xnyoLjPKfJAX6+f
	 fIXkbua+EV1Hvr5fIKLQmYgNPgVeoj6MMyRrGO72FZZvNFKZ/JGmT/lfy+fBOCM/7CYXJ
	 2P0a34JF5JEKmX1j13o96f6Yyf1ZHMYmz5w2c7Jsauf4oYDunTBpCK1riTFIdnrbnqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795996415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SAqlkXrV9qZ261VVeWYe2JWwI8+18HevVOYp4882Q4k=;
	b=P0Xo/V91iFs2BBvSbZZqycTythlkdXtN4bavIo3hrziXQbwcNrJa+BqyE8THcrKfciOM
	 EYZBxzF6aLg5Ktf/N3N0qFJN59t1b2jQ3npCFw84KjG04g8a/FkyDjkBI5/sz0+dxOalw
	 gN9gC+XF7KUsH7Ty0M7L259CX2YmKUTVHtPKjy0tYcttarPGuUdfWqEzYPLhPreIosmFG
	 KG/TBMUprbJzxkW9Gp7cC6cPCe/C05FC+SW1Ch9sqkzp+8Vn+eA4gxe3zW3ETnIIAQeKc
	 AVRnXr3wayYhz7CEiDK5mQ26dRmW+vAAgaJRh3bQKec/wb1NMNiVHxL2juAwN3GTMhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=Z73EWiJn;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B5B0606A31C
	for <linux-block@vger.kernel.org>; Sun, 29 Nov 2026 23:53:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B5B0606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=Z73EWiJn
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jd3rZ1Wfrz1XM6J4;
	Sun, 29 Nov 2026 23:53:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:x-mailer:message-id:date
	:date:subject:subject:from:from:received:received; s=mr01; t=
	1795996412; x=1798588413; bh=SAqlkXrV9qZ261VVeWYe2JWwI8+18HevVOY
	p4882Q4k=; b=Z73EWiJnQ+Fi8uIr0Rsxe7vdqotyDYIqKMyBgDja3ncHnu7yx+9
	2q8RpZMIoF3KL9qjR7m94XsTrvMPO6rd7dIa+6cJGuRP+zqU23mfvr9WywCw+5m6
	UtvDR/UM4AcSIToprkEUn1acwcUQsoCcs+5jUrqhejIOCRT37Q059U5wyvkYGYZ4
	YbGe1S6TQ5HBTjozKZSxxmqlag/n5BFD1LIVvXlLwJaC6sxDJB+1ZsfsUFmD8DuH
	91S2SFd6BPB8LLAa5O2MUk47F4MsX2SAi9qI0eXenEM8FpZ7/+Xu1i3aEVM8dSaQ
	0C4ZCDEf7+V5vY1BHjGo14SYEecZeY1gnEg==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id aTn_oq6jegIK; Sun, 29 Nov 2026 23:53:32 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jd3rX3DHRz1XM5kD;
	Sun, 29 Nov 2026 23:53:32 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Cc: linux-block@vger.kernel.org,
	Bart Van Assche <bvanassche@acm.org>
Subject: [PATCH blktests] block/044: Strip script line numbers from expected stderr output
Date: Sun, 29 Nov 2026 15:53:25 -0800
Message-ID: <20261129235326.3447865-1-bvanassche@acm.org>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

tests/block/044.out expects bash error messages referencing lines 56 and
57 for the two invalid error injection rules, while the corresponding ech=
o
commands are on lines 49 and 50 of tests/block/044. As a result, block/04=
4
fails whenever CONFIG_BLK_ERROR_INJECTION is enabled.

Strip the "<script>: line <N>: " prefix from stderr when testing invalid
rules and update tests/block/044.out accordingly so the test output does
not depend on script line numbers.

Fixes: 10f78d6a7ad0 ("block/044: basic block error injection sanity test"=
)
Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 tests/block/044     | 6 ++++--
 tests/block/044.out | 4 ++--
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/tests/block/044 b/tests/block/044
index 097dd79d3bda..24367c048d81 100755
--- a/tests/block/044
+++ b/tests/block/044
@@ -46,8 +46,10 @@ _test_rules()
 	xfs_io -d -c 'pread -q 8192 8192' /dev/"$dev"
=20
 	echo "Testing invalid rules"
-	echo "op=3DREAD,status=3DIOERR" > "$debugfs_file"
-	echo "add,op=3DREAD,status=3DEIO,start=3D32" > "$debugfs_file"
+	{
+		echo "op=3DREAD,status=3DIOERR" > "$debugfs_file"
+		echo "add,op=3DREAD,status=3DEIO,start=3D32" > "$debugfs_file"
+	} 2>&1 | sed 's/^[^:]*: line [0-9]*: //'
 	_exit_scsi_debug
 }
=20
diff --git a/tests/block/044.out b/tests/block/044.out
index 92efcddf7c8e..01d27b40d21f 100644
--- a/tests/block/044.out
+++ b/tests/block/044.out
@@ -4,6 +4,6 @@ Testing valid rules
 pwrite: Cannot allocate memory
 pread: Input/output error
 Testing invalid rules
-tests/block/044: line 56: echo: write error: Invalid argument
-tests/block/044: line 57: echo: write error: Invalid argument
+echo: write error: Invalid argument
+echo: write error: Invalid argument
 Test complete
