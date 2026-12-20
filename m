Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.26
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797795622;
	b=CkWtlmkcJlwiqMG0gpW/DQtvij/l+ZY5sm8OBkiaW2rxYRPtq1Urvq4iMi+WNHs8d5rJ
	 IYqwNzY02j2Ds3/T7eOcrS2tSCywx5q70pNH0ff/78JQNca0z1MpMUSYAF2I9Zf8d92yz
	 TLEGbXYWYYPsc6I+PluTS1hi/l/n/cHSdFAorZTsaOkLAYnOZaj+ChxfsaLE85oSAN6MN
	 r4AfYu00G9S6hTgEPwy9a31OUPuyR+RvojEJUUo7CNEja2Zw5r4GmAcVNNAdae/vG7afX
	 EpJPvc2WVI2OxJNnC0MBhq/QnbrL+N2xdfJWxIYjnaS/wuryuaRsIdS0UFCdSeuqe8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797795622;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Date:From:To:CC:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=j8Q7h+5NL6xGnUErvdiGBZuKAg5eH2hjVdPDt4+A1Lk=;
	b=kSpHrrHh9DQqmAd1AD9lHoP8y/dl+o+8RH7mAqY3kjW2N93omLmhdyevjf1vSY8I1lR8
	 C/zXflf4Y85XUWoVT6Ye3DuMn5WmHGtfkOu3faHqwJqp5eidYJCfAmk95v5g0sOZr1Hhe
	 TPO7GtfTKARENaAplchYI/MMIoN1Ca0Us9LQpuWiRoNXzYp0YIwL9A0Uqkjk9NrqhlM3A
	 VStMlJj2hmczj0+y4X03R1CWCTEHFUj2Xm/3rvvnv3vQ5CazHYC5K1XLki0DhR/QMFgWO
	 DuZZp0cT1XdvPOcfH3OQ82pk3k11xv0tkLbfR+4s6od5C5yKThHveXIQF9/HdN3shig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=uUsEzkxA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.26
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012026.outbound.protection.outlook.com [52.101.48.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71ED1606A31A;
	Sun, 20 Dec 2026 19:40:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71ED1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=uUsEzkxA
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=To/8ewWUZpvjDx3+z5GwC0oh7NgNFimieKbSsHN0g3toIvjhxazE9erZOhCWErG9TXSewJ9gNTwGNkARcrlWV7DTeJV6QwVT822KdNNppKSsYrtdOeUKyWAKmHDCNsT4m+XI3ZmbzlNmVsCGW32Wa3GpYaL2ksZCCBF4FAwyQ9ltxGfKhhzfnxQQyVqQt/zWR5B5thQ4kL65YAKIT0m3w8HsW8czTDTF9vlx4NMuGqhSRg8jRFjJ4d/i4Psk/fBVmvNy531v282VF3sLoOal0IreP0rdpQtKEfZNni4sGWNFyrXclooZ1HwyR9PEwUiLEN/waMHsUINzQSf4EoAtQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=j8Q7h+5NL6xGnUErvdiGBZuKAg5eH2hjVdPDt4+A1Lk=;
 b=EyMo4FUe1xA5h+n+x7P7r4ZtEX/8bsQmvuedaCJiVWvZAHcdh0vNnTavJJX3H8QMZfYzAOfhmH4YWLRNwsoeRX0JU5Utl6v5KASipD2X20iiF+dFGg1aMHv9nuzvYTO9dAia+430Et7RIsrC7zVR4X/KjVpxt1IsmFh0NvkLiU+y7+pFLhYz05h0FnvEmX6sYcUuy9ixsNsmB8PKqtCXncXdwRRBsSTgkz56tgqNwXX+Hnn7MV1mhNPxEktZIcDeCYG7HnN1KT1AbHhMsVUTC9wkGrQwePCsXhpYlSOcLQN6i13nEHB5F8deLYv0aLn+rThawEODRmsvpqdNkz0+Hg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=intel.com smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=j8Q7h+5NL6xGnUErvdiGBZuKAg5eH2hjVdPDt4+A1Lk=;
 b=uUsEzkxAv0Ji515tCJEjJAdGEMta68xzIOck4UKaBDMXASa4UVyU3yWvJuGHdbsN9/wxh4SeR7sHbUkTu1CyDbMf5vEd8RQxS9Sn+aYXmiBMMqITzQEakfDTo7kqHqrsBomz7v+upVhet3RDR3YNRPFAEUzrsywUf0u+9HxY34h+r99K3YrnGfRRhqLI4j5TmrHqttF2hVsr8FP/1ZV5K4wzE9cVNEwWpbvs6jqEb4+cvLQYTI9K41snYelBu0T3oha+WKsIAtW/M4YQfdmKaKrORzL/QJHzW0qHJ8w+hjhioA+fCO4wfMibPghO2+Ip+ihElkqtkQyiIcVnSvWS5Q==
Received: from BN9PR03CA0140.namprd03.prod.outlook.com (2603:10b6:408:fe::25)
 by CH3PR12MB8259.namprd12.prod.outlook.com (2603:10b6:610:124::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Sun, 20 Dec
 2026 19:40:15 +0000
Received: from BN3PEPF00022BCC.namprd03.prod.outlook.com
 (2603:10b6:408:fe:cafe::56) by BN9PR03CA0140.outlook.office365.com
 (2603:10b6:408:fe::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Sun,
 20 Dec 2026 19:40:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 BN3PEPF00022BCC.mail.protection.outlook.com (10.167.248.164) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Sun, 20 Dec 2026 19:40:15 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sun, 20 Dec
 2026 11:40:06 -0800
Received: from localhost (10.126.230.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sun, 20 Dec
 2026 11:40:05 -0800
Date: Sun, 20 Dec 2026 21:40:02 +0200
From: Leon Romanovsky <leonro@nvidia.com>
To: Stuart Summers <stuart.summers@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <linux-pci@vger.kernel.org>,
	<iommu@lists.linux.dev>, <linux-block@vger.kernel.org>, <linux-mm@kvack.org>,
	<thomas.hellstrom@linux.intel.com>, <rodrigo.vivi@intel.com>,
	<alan.previn.teres.alexis@intel.com>, <fei.yang@intel.com>,
	<anoop.c.vijay@intel.com>, <riana.tauro@intel.com>,
	<matthew.d.roper@intel.com>, <matthew.brost@intel.com>,
	<logang@deltatee.com>, <jgg@ziepe.ca>, <lukas@wunner.de>,
	<m.szyprowski@samsung.com>, <robin.murphy@arm.com>
Subject: Re: [PATCH 4/4] PCI/P2PDMA: Reject bus addresses beyond the client
 DMA mask
Message-ID: <20261220194002.GJ21659@unreal>
References: <20261218214701.316110-6-stuart.summers@intel.com>
 <20261218214701.316110-10-stuart.summers@intel.com>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <20261218214701.316110-10-stuart.summers@intel.com>
X-ClientProxiedBy: rnnvmail203.nvidia.com (10.129.68.9) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BCC:EE_|CH3PR12MB8259:EE_
X-MS-Office365-Filtering-Correlation-Id: 9a1e64eb-d845-415f-7eaa-08df5ed1122a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|376014|7416014|82310400026|36860700016|18002099003|22082099003|10067099003|261009223027099003|261021121427099003|261021123027099003|261021135927099003|261022075727099003|261022105027099003|261102123227099003|261028144727099003|261026121527099003|261026140227099003|56012099006|4143699003|11063799006|5023799004;
X-Microsoft-Antispam-Message-Info:
	koIoXB2xRAv6eiZp2oLCD/fMIiRgQIMGeLtxzgU9rnbzS2IUSmpAsowhwDuHfPvxsv1dMBJ6Knf4JF1eSsp80ZLVJo2coenLjJVLG3802oerWqlX/kFiglk++Fvi/lwUXTEOuuK9qPhpSDaQ2gExT/ObBc98JIeXBF1JQn+Kgli+8C0bJcf7oIsRxD40r0D2Qt0P8xLuB/WzBvwMmdF4ZSd2pwjE+GeqYrjAio5HSKk4R016OOIU8zEKrlQ8ytTqjilLBPet1BWGrwFLujsuxjDA8aNdGd4Yni2TNhDb424U6OiRRD/pmqzJhH5UQI07r9oNdq94d1t3eA/cINznadOIXJ8NO8YgO0tOEUu4NBcv0nKvS8qpHriZXzkV7r0BFFZ77LKCai/XW3zTknkxe1Ioih5VV0Z377ZrJG9OUSv80nigv88GRJ+/lR5Im4jJKQ7ipOrrGAN+P9HR3PqBxGJ0IlUavcrili41cyfrk2bIB9c8nH92vf7hbFSaVKf0mqXiG4DEv+2CwiSLMPtqV8Oig+0yCtpXFnrYk6hCgUzzNOz7PYvIYF9sS0wO1UEOrlXxv+gOV88gnatJO0t1+rBt9SvC56+jb7Jut4BWey9NVY88+lQtx/FY58KDd6tc1XuU3klR96cc/rdi63XkW65ELqoToX9Bs/rvkxWmxm/NbysKHS+RB3VHsNEVP1e1kG7ZtRO2Fy9w/pFdmsvLJw==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(7416014)(82310400026)(36860700016)(18002099003)(22082099003)(10067099003)(261009223027099003)(261021121427099003)(261021123027099003)(261021135927099003)(261022075727099003)(261022105027099003)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(56012099006)(4143699003)(11063799006)(5023799004);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	vj2qs3TMz3Tupfl3HXZSbp8lu38YCzYH9s6DGhNoy1V4EVgbOJ0bjMWwDu9PdQgjwB7O6XTtEfxfWwtM5FgHzA9h9jfPKyyUjGWusiPwcIYp82rf/QMTQYeI3Q0Zu9Cdp6wppW4zKN1a7JPSt+vN7ChzIOUVBCKx2tDkBufk4ZqcPjvJmx4AdG2lOjLGHJPtGl2ljtTozmAAfBUGs6WbuJeZbKZ17N7dJbTgPFfOGCpWal2iz5RAdW9LHlCN9G7Ic3TsniWE2f6lPGrqPGDtqnTciF32IEovTt4EjUu56b4gWcUnGze1V+pZHKUyNX9CxflBzDjpMVgNDUdD4t2BCjgl31C9gyvjf67TRjfJmKfF8ARhfws1qenCwbDuHN2WqLIanHKSTi/3r2JYX2Ot8HL0hZmWS4WBh8ABiqt3S4AFiDRUusSxtVZm7RIyLsYw
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 Dec 2026 19:40:15.4097
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9a1e64eb-d845-415f-7eaa-08df5ed1122a
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN3PEPF00022BCC.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8259

On Fri, Dec 18, 2026 at 09:47:05PM +0000, Stuart Summers wrote:
> PCI_P2PDMA_MAP_BUS_ADDR mappings use the provider's bus address directly,
> with no IOVA allocation or dma_capable() check. A client with a DMA mask
> narrower than the provider's BAR bus address is handed an address it cannot
> reach, and silently truncates it.
> 
> Return PCI_P2PDMA_MAP_NOT_SUPPORTED if the client can't support the address width
> requested.
> 
> Signed-off-by: Stuart Summers <stuart.summers@intel.com>
> ---
> v2:
>  - Move the calculation up to pci_p2pdma_map_type() to prevent clients
>    from attempting to map.
>  - Drop bus_dma_limit check.
> ---
>  drivers/pci/p2pdma.c       | 11 ++++++++++-
>  include/linux/pci-p2pdma.h |  2 ++
>  2 files changed, 12 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/pci/p2pdma.c b/drivers/pci/p2pdma.c
> index 9e6e22542a92..a6558bbaef73 100644
> --- a/drivers/pci/p2pdma.c
> +++ b/drivers/pci/p2pdma.c
> @@ -286,6 +286,8 @@ int pcim_p2pdma_init(struct pci_dev *pdev)
>  		p2p->mem[i].owner = &pdev->dev;
>  		p2p->mem[i].bus_offset =
>  			pci_bus_address(pdev, i) - pci_resource_start(pdev, i);
> +		p2p->mem[i].bus_end =
> +			pci_resource_end(pdev, i) + p2p->mem[i].bus_offset;

Doesn't pci_resource_end() return the end of the bus address range?

>  	}
>  
>  	ret = devm_add_action_or_reset(&pdev->dev, pci_p2pdma_release, pdev);
> @@ -1149,7 +1151,14 @@ enum pci_p2pdma_map_type pci_p2pdma_map_type(struct p2pdma_provider *provider,
>  	rcu_read_unlock();
>  
>  	if (type == PCI_P2PDMA_MAP_UNKNOWN)
> -		return calc_map_type_and_dist(pdev, client, &dist, true);
> +		type = calc_map_type_and_dist(pdev, client, &dist, true);
> +
> +	if (type == PCI_P2PDMA_MAP_BUS_ADDR &&
> +	    provider->bus_end > dma_get_mask(dev)) {
> +		pci_dbg(client, "cannot reach P2PDMA bus address %#llx of %s within its DMA mask\n",
> +			provider->bus_end, pci_name(pdev));
> +		return PCI_P2PDMA_MAP_NOT_SUPPORTED;

Why don't we return PCI_P2PDMA_MAP_THRU_HOST_BRIDGE here?

Additionally, this rejects the entire connection regardless of the actual
addresses in use. This applies even to the simplest case, where both peers
want to connect to the visible physical address, which is reachable from both
devices.

Thanks

> +	}
>  
>  	return type;
>  }
> diff --git a/include/linux/pci-p2pdma.h b/include/linux/pci-p2pdma.h
> index 873de20a2247..58f2d1ce936e 100644
> --- a/include/linux/pci-p2pdma.h
> +++ b/include/linux/pci-p2pdma.h
> @@ -22,10 +22,12 @@ struct scatterlist;
>   * A p2pdma provider is a range of MMIO address space available to the CPU.
>   * @owner: Device to which this provider belongs.
>   * @bus_offset: Bus offset for p2p communication.
> + * @bus_end: Last bus address of the BAR backing this provider.
>   */
>  struct p2pdma_provider {
>  	struct device *owner;
>  	u64 bus_offset;
> +	u64 bus_end;
>  };
>  
>  enum pci_p2pdma_map_type {
> -- 
> 2.43.0
> 
> 
