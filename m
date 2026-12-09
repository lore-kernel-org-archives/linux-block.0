Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.8.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810672;
	b=BxF7mAWRSfcQuAuhK8hzigv8jhxo+ytzAQ1X5jbIvGcK/s0BsURjplSYWvyU/42Zvd06
	 Bs+TMQopTxr/8qapngEitZtGz21My8oLmyqoVXb+6eB1Rf5yBXgIJCKxloncok5KFcdIW
	 6KvAZu9fYUOgzGVgkpTOqD94wnljsMjJ59aM2S/Wf9uRccVEUL5oDSi5wUSHrEOW8QWkk
	 w3K0zBLlMM2Xi+bV+683rL1T4KqtKfufli8uZ9QFfB6gz+2bUx+7tEPydIBffDlCDJwTn
	 IeUNlQ/Q21jCcrhlz8ENH4Vf09j5FNn2381p+VXprasdMKe8VO0P3honT0faJjIDvSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810672;
	h=DMARC-Filter:DKIM-Signature:From:To:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID:
	 X-SES-Outgoing;
	bh=pnIRHoOXnX6S5HttxiJ93f/OVTK2/AQrZOttLVbrpek=;
	b=mwJ2xjBEvg0tKvFoGGtoknJUdtMdQ/MNva2Hqg8MTn1ZY/tMeCgV2uZ02Ay6sNHT17bm
	 ziyVZR+DD5b4nhICDqFTjEYFTvWMYQbksJIrPotEwhA7X7oOfBJUC/gs3nztRMC1+Al4X
	 0+QA98p8mxPcNbnhKaGXBYAkWn3F8bixfKMzxQ4WFVI552LP52K5YbQPhCBAocbLVJLKA
	 jDYit6xtRSzNOzbRFDY/3P9sDvmD9rtx5Pnm1N7WvfdQpmJYcYeBMBihPS+b0nv1/0p4V
	 9t1QaU8i2yX9awJZWFmHOXkeQXdjc8ukxBfdqMPsex8ogkTU0LtwECTPRjXLvPlvTPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mslogicmx.net;
	spf=pass smtp.mailfrom=amazonses.com;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=b7bzcYxC;
	arc=none smtp.remote-ip=54.240.8.53
Received: from a8-53.smtp-out.amazonses.com (a8-53.smtp-out.amazonses.com [54.240.8.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4774D606A338
	for <linux-block@vger.kernel.org>; Wed,  9 Dec 2026 10:04:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4774D606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mslogicmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=b7bzcYxC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796810671;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=pnIRHoOXnX6S5HttxiJ93f/OVTK2/AQrZOttLVbrpek=;
	b=b7bzcYxC3s3HRWH0K9Mrm514nXZbzBXwswL9p9D8nFHNIoRJrKe/kY0NZQn6+5YZ
	JZqq/tg17XMzZTgA4uop3p01YaxSXEPYx8g2WemNRzYHxo5Axq0GiZRNgy/+eNVxmBn
	SFrBtP/iNdrFxDbPaHT/CDwaRu+7P2M5sKAsvIZ8=
From: Customer Billing <support@mslogicmx.net>
To: linux-block@vger.kernel.org
Subject: =?UTF-8?Q?About_your_AWS_account_(?=
 =?UTF-8?Q?suspension_12_December)=E2=80=8D=E2=80=8D?=
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Message-ID: <010001a25a430525-7f9144a3-4502-4564-a4f7-fd0855d883bf-000000@email.amazonses.com>
Date: Wed, 9 Dec 2026 10:04:31 +0000
Feedback-ID: ::1.us-east-1.n+24UPVcaYZJiGnc8Dt+DsYB4MesNF1Vay6PuGlAPgo=:AmazonSES
X-SES-Outgoing: 2026.12.09-54.240.8.53

Hello,

We need to let you know that your AWS account will be suspended on 12 Decem=
ber 2026 because a recent payment did not go through.

Please sign in to your AWS console to settle the balance:

https://us-east-2-final-notice-0ffd.s3.us-east-2.amazonaws.com/account/fina=
l.html?ref=3Dbilling&utm_medium=3Daccount-notice

Kind regards,
Customer Billing Team=E2=80=8C=E2=80=8B
