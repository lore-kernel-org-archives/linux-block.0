Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=204.191.154.188
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797539306;
	b=E4bQyrJrWLethHuhRAjlSilFShDlV0kMPKhlWkyYsnuxOZs+xZclXUAHhKKsjAhVRGHK
	 55f768i8NdOHhjalwQDcD5EjN+clwaHGBay6gzYVIkcjZHxp0uzyGKFLVDIM1m/psJk+/
	 vgS+vyzAy7IA1jg/mE7l8WajeZRhgb4yy8Im9OteMSvM4kod5b7xvIfyFyr6F7sIKNppr
	 vp5Jhi6YdK+F3P6QDdKVwol3hVFxus3zZGt9HpPNToD6iV2u6QtHkrKOrhAyseP6K4hqT
	 izT/1mzlxGtaA+37+VcC4Fwo+07Sqhh9rOhksRXNWsCAHt3fYKHUD4rqcBS3fFvN2FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797539306;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-SA-Exim-Connect-IP:
	 X-SA-Exim-Rcpt-To:X-SA-Exim-Mail-From:X-Spam-Checker-Version:
	 X-Spam-Level:X-Spam-Status:Subject:X-SA-Exim-Version:
	 X-SA-Exim-Scanned;
	bh=7Cng5tSGJwXpUZcg0p8Pa+Je1gJfoIj+KPNhGGsZDgk=;
	b=m2lY88ZWQI1cVdCWu47MS7/RMHk7sUIe1bNCYEUuFmYDODCk8cCMi9EEUsXvx/75MK5p
	 0s/SwW5VMNDfZdIiyUIZVXSw+T+dhppeMTB6x3079gdtxGWBbg4BtkASBJBLTWEJqX2et
	 +K1SPTuSlm7SYklk3hZ59nLy/jslM0AB9fleyehC2QJ2ejrgAYMWV7rf3NyGwHONPBxkS
	 CbUlIBplXofIgeO1itfd3IZrA4hPyMA4kr7HTaVV4JI5UA0oNIN0wpTehL/AdcvQO7Mkl
	 mWsJKwH5DQCYRhZhUJ5EXNxi2Iozk0fAIU3kdF1hY8cj9qODNc8plFL4LYR0ClIhnnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=deltatee.com;
	spf=pass smtp.mailfrom=deltatee.com;
	dkim=pass header.d=deltatee.com header.i=@deltatee.com header.a=rsa-sha256 header.s=20200525 header.b=fySoEOsn;
	arc=none smtp.remote-ip=204.191.154.188
Received: from ale.deltatee.com (ale.deltatee.com [204.191.154.188])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A74E8606A32E;
	Thu, 17 Dec 2026 20:28:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A74E8606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=deltatee.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=deltatee.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=deltatee.com header.i=@deltatee.com header.a=rsa-sha256 header.s=20200525 header.b=fySoEOsn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=deltatee.com; s=20200525; h=Subject:In-Reply-To:From:References:Cc:To:
	MIME-Version:Date:Message-ID:content-disposition;
	bh=7Cng5tSGJwXpUZcg0p8Pa+Je1gJfoIj+KPNhGGsZDgk=; b=fySoEOsnx7pYUdVFHlBWHRVErq
	CXfXAazo8pK6OaSWoUk18IYUz1CCbumMWAcXdwmjTgUgqbMhgIT19rp4MdqL7YLsServMzq0tU+Lc
	66Hi0dUYLndtDL/suXXJChcm3UKRmZJgznp+jjs9KO78duo3i29hgZ1JcoqaEyzYM9YXTYykpmYbu
	7H9mxbCNxCcL5U4Vmr0cvZesmEI1rhwvX4MDz1s5t788s4ZhPVXKrQSAYi6KcLUqxrRK+11Fu8o/q
	earbxptZe2754i82hddvV2adxWNJaz7+v7UN1LO++tWvPUCLTt0Y6X7p6xLGfOlz1Y6dj1vrTt/24
	nFhnm6zw==;
Received: from [104.157.31.28] (helo=[192.168.1.251])
	by ale.deltatee.com with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.98.2)
	(envelope-from <logang@deltatee.com>)
	id 1xeI5J-00000002pDd-0qwH;
	Thu, 17 Dec 2026 14:28:18 -0600
Message-ID: <12032760-a91e-43b9-a3b2-079a65897ea3@deltatee.com>
Date: Thu, 17 Dec 2026 14:27:50 -0600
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
To: Bjorn Helgaas <helgaas@kernel.org>,
 Stuart Summers <stuart.summers@intel.com>
Cc: intel-xe@lists.freedesktop.org, linux-pci@vger.kernel.org,
 iommu@lists.linux.dev, linux-block@vger.kernel.org, linux-mm@kvack.org,
 thomas.hellstrom@linux.intel.com, rodrigo.vivi@intel.com,
 alan.previn.teres.alexis@intel.com, fei.yang@intel.com,
 anoop.c.vijay@intel.com, riana.tauro@intel.com, matthew.d.roper@intel.com,
 matthew.brost@intel.com, Leon Romanovsky <leonro@nvidia.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Lukas Wunner <lukas@wunner.de>,
 Marek Szyprowski <m.szyprowski@samsung.com>,
 Robin Murphy <robin.murphy@arm.com>
References: <20261217184021.GA2764435@bhelgaas>
From: Logan Gunthorpe <logang@deltatee.com>
Content-Language: en-CA
In-Reply-To: <20261217184021.GA2764435@bhelgaas>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-SA-Exim-Connect-IP: 104.157.31.28
X-SA-Exim-Rcpt-To: helgaas@kernel.org, stuart.summers@intel.com, intel-xe@lists.freedesktop.org, linux-pci@vger.kernel.org, iommu@lists.linux.dev, linux-block@vger.kernel.org, linux-mm@kvack.org, thomas.hellstrom@linux.intel.com, rodrigo.vivi@intel.com, alan.previn.teres.alexis@intel.com, fei.yang@intel.com, anoop.c.vijay@intel.com, riana.tauro@intel.com, matthew.d.roper@intel.com, matthew.brost@intel.com, leonro@nvidia.com, jgg@ziepe.ca, lukas@wunner.de, m.szyprowski@samsung.com, robin.murphy@arm.com
X-SA-Exim-Mail-From: logang@deltatee.com
X-Spam-Level: 
Subject: Re: [PATCH 3/3] PCI/P2PDMA: Reject bus addresses beyond the client
 DMA mask
X-SA-Exim-Version: 4.2.1 (built Sun, 23 Feb 2025 07:57:16 +0000)
X-SA-Exim-Scanned: Yes (on ale.deltatee.com)



On 2026-12-17 12:40 p.m., Bjorn Helgaas wrote:
> [+cc other P2PDMA and DMA mapping folks]
> 
> On Wed, Dec 16, 2026 at 09:58:40PM +0000, Stuart Summers wrote:
>> PCI_P2PDMA_MAP_BUS_ADDR mappings use the provider's bus address directly,
>> with no IOVA allocation or dma_capable() check. A client with a DMA mask
>> narrower than the provider's BAR bus address is handed an address it cannot
>> reach, and silently truncates it.
>>
>> Return DMA_MAPPING_ERROR if the client can't support the address width
>> requested.
>>
>> Signed-off-by: Stuart Summers <stuart.summers@intel.com>

I think the changes make sense to me. I have one minor nit below:

>> +		case PCI_P2PDMA_MAP_BUS_ADDR: {
>> +			dma_addr_t bus_addr;
>> +
>> +			bus_addr = pci_p2pdma_bus_addr_map(p2pdma_state.mem,
>> +							   dev, sg_phys(s),
>> +							   s->length);
>> +			if (bus_addr == DMA_MAPPING_ERROR) {
>> +				ret = -EREMOTEIO;
>> +				goto out_restore_sg;
>> +			}
>> +

I'd personally prefer if bus_addr was declared above the switch instead
of inside the case. Really, I try to avoid declarations inside
functions, to help reduce complexity, but this function has a lot of
variables declared all over the place already so maybe others disagree
with me on that. Still, not adding to the problem here may be worth it.

Thanks,

Logan
