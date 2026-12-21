Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797840510;
	b=qVOcKqLoNxv5/G2l2KSBuSBHXuDgAMXqsgJWR+oI8eAS0rzPjVEuTaEpY4Bcx7i90YVl
	 xpbGbSEiy9w1wXQOgrkLmggwOgFahXf3jQTfcXz3Ld9eeyabTanB0WfO1fDvWZaleDkI4
	 HazwOlflmODx4T48VpE5CqLG6sy2zUXLxwNQ5pCQco229og4B0nC37evD8J6aMtOj9APU
	 kZvW8fuyOuhqLdE9NHv3PPM4xT4BkeLgw/6B7v6QHodtuIr5ePuhxQTrsw1/lz9KRlFTO
	 OavTwiqxOSOVUwqME2qnKpGBmCNB3rlSUXER84LLwIvpRsIYEVsdyTZYuVg7NpK+WoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840510;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=81nXIAw0bOsg+If/LJC7AJt1ExDF3BrIBzYff5GcemM=;
	b=yzMGVSIlQi+pw+9ASSaEOQw0Ahs4uRtEUUS4M+2KZvUTWpJABSJL8ya03p+RkR7pykuz
	 26j+f6a2VZv0y+35YX366CLjUaOYx45fOT3+4JFvdMmRlY7UyQJpVkFbJAtMxwsQHwd+i
	 T/SIDv+X3sEHzhtHYiwXdkPkqqCI/xkjOCJbcQ/uW0ULAQGB0SIKKvBwFyDbTjVHyPG6N
	 Xl0zBVLxfiw9baveZAluoWYj4IsyBbh9P8hbJSZIVyutzi0vTBdL8ZbyVF1TxF40/RljB
	 K5pksp8RZm55MSmZKW2pmOm/7YVFWbQHyWmz2CskWndkAvCmHOUbgN+PSCk/mSpJ1cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=ytrFh9ne;
	arc=none smtp.remote-ip=115.124.30.99
Received: from out30-99.freemail.mail.aliyun.com (out30-99.freemail.mail.aliyun.com [115.124.30.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64910606A31A;
	Mon, 21 Dec 2026 08:08:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64910606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=ytrFh9ne
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797840507; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=81nXIAw0bOsg+If/LJC7AJt1ExDF3BrIBzYff5GcemM=;
	b=ytrFh9neA2EvfW7uRkeDhgp1INFcUkZ1aXwK3JV6Sm4Dtv6icLGSRNp2ZYq8M3riAi6RLMSIy7ZaLFt7DR6V3hlVoKQfKEhPVk0w2uaLao8grm2+DUUkZhFZqsHfZWpxQ5FUhr3Kp3Mpmgag/PvuhgnUVH8sGzEkXz/pmH5/G5A=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R221e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033068066194;MF=mengferry@linux.alibaba.com;NM=1;PH=DS;RN=4;SR=0;TI=SMTPD_---0XHpAih2_1797840496;
Received: from localhost(mailfrom:mengferry@linux.alibaba.com fp:SMTPD_---0XHpAih2_1797840496 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 21 Dec 2026 16:08:26 +0800
From: Ferry Meng <mengferry@linux.alibaba.com>
To: Ming Lei <tom.leiming@gmail.com>,
	Shuah Khan <shuah@kernel.org>
Cc: linux-block@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH] selftests: ublk: fix kublk crash on a missing option argument
Date: Mon, 21 Dec 2026 16:08:16 +0800
Message-Id: <20261221080816.43599-1-mengferry@linux.alibaba.com>
X-Mailer: git-send-email 2.19.1.6.gb485710b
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

Running "kublk add --help" segfaults. kublk implements "help" as a
subcommand, so getopt_long() returns '?' for the unrecognized --help
option. It also returns '?' for a missing argument to a known option,
as in "kublk add -t".

kublk treats these options as potential target-specific options and
checks the first character of the next argument. If the option was
the last argument, optind equals argc and argv[optind] is NULL.

Check optind before dereferencing argv[optind]. Report only the
offending option to avoid passing a NULL pointer to fprintf().

Fixes: 810b88f3dcb6 ("selftests: ublk: support target specific command line")
Signed-off-by: Ferry Meng <mengferry@linux.alibaba.com>
---
 tools/testing/selftests/ublk/kublk.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/ublk/kublk.c b/tools/testing/selftests/ublk/kublk.c
index 115f25351d30..57cb925d1bd4 100644
--- a/tools/testing/selftests/ublk/kublk.c
+++ b/tools/testing/selftests/ublk/kublk.c
@@ -2179,9 +2179,10 @@ int main(int argc, char *argv[])
 			/*
 			 * target requires every option must have argument
 			 */
-			if (argv[optind][0] == '-' || argv[optind - 1][0] != '-') {
-				fprintf(stderr, "every target option requires argument: %s %s\n",
-						argv[optind - 1], argv[optind]);
+			if (optind >= argc || argv[optind][0] == '-' ||
+			    argv[optind - 1][0] != '-') {
+				fprintf(stderr, "unknown option or missing argument: %s\n",
+					argv[optind - 1]);
 				exit(EXIT_FAILURE);
 			}
 
