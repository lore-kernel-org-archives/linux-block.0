Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796106520;
	b=RQFevwVL0mtmG1GUAmrM2l+U1H1s4ncowkze5QRIhFAjgflwUA+oOoZnXIeS1GHk5opP
	 mqhYiUyfYngOhVpRoFNz10TIgjaJOVRN2SxRICOvhzbt9uMm0yR38JxBjR7nLOqsCBmEX
	 Qg1kFf2u7d3pQ+gxlxWYhBZ3kcsSBS+JicI6sf0J9NsPfq2HC6UKDUwd9j6CNRnKoghVF
	 IVHPBisjBziVAKswTmcJvswkBOcqAQ0bdFcQxDSJfYt7fJlcR2HWnShQFfUL4MoDmBrV9
	 L9QqFo/YjchyUTtcKNmANipwYzU1gEyZHK9LReKUMrPrrhBA1GybwS8acu6G77Kg61A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796106520;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=GJfOLVO+DgOhNKwxNYFq9pDw3nUOSJmj2E+GMndQa4A=;
	b=pQLx9mnEwr6uiCEr2sAAwT/HtyjC+AEK/mCa4hFM43+BbYkrZ6JtsJAADSUh6hpiAGNV
	 R8gaCuPXeWI31zf/oKdrPSLIDdFvaOzXkPtj63NHcnSfB4dKSIp7aCIGQHrYqqtgENo3q
	 0KfJiDZ5d7jMvPj1aRc1QiJvC7v+pzHbbvlN1lWMQZNhsXQq50rTjfFk902KpownswN6I
	 d+1DmFUxaHGzQLQXbKksHJCAkzz9mYpAYnx2JKXGbfkPaqv8j9otRTHsJKGpGRIUETc/x
	 KR5ksvBMTM/418EbR/xq3/v69U+S/pwvUvdu+WX+OwTZFqU/xjlYBnTx4BMWljrJxOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c8zXuZ9w;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A084F606A320;
	Tue,  1 Dec 2026 06:28:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A084F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c8zXuZ9w
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796106520; x=1827642520;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=GJfOLVO+DgOhNKwxNYFq9pDw3nUOSJmj2E+GMndQa4A=;
  b=c8zXuZ9wnhpoLI5i/19lW3KzRj5v4jL1XOEGUucgAN/UxZZ4emvZ6YL4
   htiyMtbnirFd6YS6gGwsnXv2v184pNhAo6vCWNe04e+e8Yn54TXqEicep
   vLxtvL8lT2N0fxzIhN4mpBkXUx9qe/pPnhWVclPCxfeidRiZNLfIUVclm
   DTh+096QeLEoc50rvMXPFAQeUefymZPI+II3uDUkCp0A2hv9Svx6EGE0u
   p+w8S1T1z1nbQJtslSdaegGw6Re2LbLwPmGQSeDf+J/F+r5md7/aQD+az
   F0DhxzC5ffsZgDZ06EfXGZGDFYaYV10UdDoFInbRV8ZhK9DPuCYi9Mhfg
   A==;
X-CSE-ConnectionGUID: aa3pYAOQQgaBQngNRIjeTw==
X-CSE-MsgGUID: 8uMzcpf2QT+SLEMDqPK74g==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="5034318"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="5034318"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 22:28:39 -0800
X-CSE-ConnectionGUID: obRTGsrFSAqw2LJq6HNtDA==
X-CSE-MsgGUID: FsN0UU9ZQr2Ii456QCNv1g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="14796039"
Received: from blu2-desk.sh.intel.com (HELO [10.239.156.26]) ([10.239.156.26])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 22:28:35 -0800
Message-ID: <7e6c65cd-e6d9-4095-b828-baff9da73200@linux.intel.com>
Date: Tue, 1 Dec 2026 14:28:33 +0800
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [REGRESSION] DMAR fault by Intel H97 SATA controller since
 "block: Increase BLK_DEF_MAX_SECTORS_CAP" (6.17-rc1)
To: Laurence Oberman <loberman@redhat.com>,
 Tobias Laas <tobias.laas@posteo.de>,
 Thorsten Leemhuis <regressions@leemhuis.info>
Cc: Niklas Cassel <cassel@kernel.org>, Damien Le Moal <dlemoal@kernel.org>,
 Jens Axboe <axboe@kernel.dk>, regressions@lists.linux.dev,
 linux-block@vger.kernel.org, linux-ide@vger.kernel.org,
 iommu@lists.linux.dev, linux-kernel@vger.kernel.org,
 David Woodhouse <dwmw2@infradead.org>, Joerg Roedel <joro@8bytes.org>,
 Will Deacon <will@kernel.org>
References: <5ad27a97aafbc08a8702d5b90d09cd59@posteo.de>
 <awSs5Cw3hFkf4O4T@ryzen>
 <7eb28c6334a655eb5bfbf3035cf1f1ff1041bb3e.camel@redhat.com>
 <ea064dc05dbf146814f1495adad4d39e@posteo.de>
 <8bb1bdab536b9f727b00e6b6d2246f44d5ff8567.camel@redhat.com>
Content-Language: en-US
From: Baolu Lu <baolu.lu@linux.intel.com>
In-Reply-To: <8bb1bdab536b9f727b00e6b6d2246f44d5ff8567.camel@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/25/26 20:45, Laurence Oberman wrote:
> Lu, is there a known Haswell erratum here? If so, a platform quirk
> that disables superpages (or restores the common-denominator rule)

No, I haven't seen any erratum on this. A quirk for the affected
platforms seems to be a right approach.

> when the igfx DRHD lacks superpage support seems like the right fix,
> along the lines of the earlier Geminilake igfx superpage quirk,
> rather than limiting max_sectors in libata.

Thanks,
baolu
