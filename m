Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894190;
	b=lWQ6MpG4HJPwBe0oV+zRXHB2qJfM8u75gkeurzV/QrJ7HIpOnIL75M8t6zzrIm4vQgeB
	 4st8yAO6ZWCmHexif008iOPBUD7CUNydjLVHy3B0kMrLYLVkpWkd8mxz/jzEJ2cGE29aj
	 cnLM+go0s6iDxsvlFnKzs7AxzsWo40Nduhlb6XlE7o44PcO3RzqWBmkPXBQ0haG4NRBrH
	 THRMISkHMSWUzmVTt74FmsJpsQfyqDn81xMKCXikFFedV/vbr3tVZWSpSADs4u8rbUNec
	 oeVngOZGOEMu4KDityGqm3WFZw87JBs9owchD6w9i9a1f/5bDvdmxVhbVhubf3YkwQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894190;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:
	 Feedback-ID:X-SES-Outgoing;
	bh=9T/VbXy9/x8+jJJDz+sJ2RjP8zIMoqsPbX2Gn3Abm1o=;
	b=KwCymruz2OdCsMVQqd/ZJQ/WTWE68CpwguHvVCCR4VljNnwpaFDIJXqVKS1w16A4JMhf
	 5cinlQouzaFp5RKjOz13vYtEzqJOpKLXr3SB2OaqdAoTJID20nXyiFzZWMPtlN5qG9Orr
	 UHDcfD895Hz68D9uopXXIk3+03no+XlznilRKPhb9F/z1DFfbwmfMjmd47hZaqhDcv7re
	 HGxyg2fFWk39SuRTP6+atoerfjvN9VzBZAFV7CyRO4xQ5yVjL8XSYpDvOvIJumanen4J1
	 IGSKkxKhkodUlk+MOJ+5b2YxsX9e1xahcM7TJVcovvbamfHhUKu+PfnQJvMlILmGG3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=chinamailservice.com;
	spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com;
	dkim=pass header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=yVHoT0MN;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=JtdPh63X;
	arc=none smtp.remote-ip=23.251.234.100
Received: from e234-100.smtp-out.ap-northeast-1.amazonses.com (e234-100.smtp-out.ap-northeast-1.amazonses.com [23.251.234.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 071D9606A31D
	for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 09:16:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 071D9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=chinamailservice.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=yVHoT0MN;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=JtdPh63X
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n; d=chinamailservice.com;
	t=1796894189;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date;
	bh=9T/VbXy9/x8+jJJDz+sJ2RjP8zIMoqsPbX2Gn3Abm1o=;
	b=yVHoT0MNIb4W8EDxT+FfsSynkXTzT9BthsPr5De6WPDJe5OKmhIjZFpAnV1jSGBT
	vgG+ye72GnBoah0HuxYRQQB9U9c+muh0fjQtWLM0KcvdPKdzuQ/rJSN7ywjWPkeH8du
	eZH8AVSzctC9RpknP/gjGmJi4GKHV+lE0xPMqv4S7nlL8+tb8zdt7H7ez4znw8zTF/y
	C5ezZZ5VjNUEUI2Sts8ZWJUiec9l1xzd+J2QPDeePDzzvyTH3eS7fQmwRJ1EMCXkiAj
	kN/fg4HaMCYkJDT1npnGEWwugKptxQbWv4VYg6EZoMXOM8FQs058uLEE6NFJBX1nNP6
	hlklotb2dw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796894189;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=9T/VbXy9/x8+jJJDz+sJ2RjP8zIMoqsPbX2Gn3Abm1o=;
	b=JtdPh63Xx6T/q1Ay46ts1DWW8TbatWo5Sn0WBHKh+j7l0aN2WdJWbjxmSEf0ECLN
	C5Rk2YdqH8yFxPwPOXNoOciqGRMzM3gSl4jCuVAizJhs3Y71HDjtxyBwYer9VDOvuvR
	QEC5npv2EiVpmyiP7bA436yP7JdRnSr+Z57x63Tc=
From: Customer Care <care@chinamailservice.com>
To: linux-block@vger.kernel.org
Subject: =?UTF-8?Q?Scheduled_suspension_of_your_AWS_account=E2=80=8D=E2=80=8C?=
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
Message-ID: <010601a25f3d6542-8c0223f5-9442-4f57-a353-42d0e206b40e-000000@ap-northeast-1.amazonses.com>
Date: Thu, 10 Dec 2026 09:16:28 +0000
Feedback-ID: ::1.ap-northeast-1.Ft7eluOYmSKQUkTcnI8PM+9Xat6Asi8qc1bS/8WgUkQ=:AmazonSES
X-SES-Outgoing: 2026.12.10-23.251.234.100

Hello,

An unpaid balance on your AWS account has placed it in the suspension queue=
. The suspension takes effect on 15 December 2026.

Sign in to your AWS console to settle the balance and remove the account fr=
om suspension.

Kind regards,
Customer Care

https://us-east-2-suspension-notice-c529.s3.us-east-2.amazonaws.com/account=
/suspension.html
=E2=80=8B=E2=80=8B
