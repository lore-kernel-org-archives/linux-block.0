Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140641;
	b=KAbGnG3Nw6R06MyKgUIAX2kKtj5fJwQnV4OfIZdYfAgFxaX0uD92RKHyryQRTOB6KCyR
	 kZ2uY0M074zKQTMCSHvSX034EoNM/THkuEjvgV6DteszbpJDoYhnocTB3cTQ6PSg3cDF6
	 VB53muavq0rp9yn+2tYJZK1gN9wKsDqfg9KF1IaFWrB2cxhOysn2Q8ZFLUSb3Y2Mt+RV5
	 4trCEzDhCuiA45QPu0yvTAszDhXdRin3xB7s61uAPuyIXxbf9OXgEAKxmT9BdN9LSnL7z
	 ZRyDzbZA9FgA53UwPY8+HZ49Y6yqs+rww0Y7KBoTP1bqA86p1pM8WZSmAvwXVSdjh3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140641;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OZ8XNeug5aja6CKCBbQUT8VJWCRc3AJiWFAAhW5Qnxc=;
	b=FGkoug/f2RVqcWIjVZw+j1eC8aJr0eGJ27XkWbiodhN+Jq3POiaT6UKTjvDM1cbcwsSH
	 SZkvvITcX4YUe2YJ5KXmSIk0TjEBAAEIR3ZCfZYLls75UsXwnlC//+H6ik+uPKKQ3xmXU
	 90++m8njJIRvwIr5/LfXBlrzfypMrZyoZYGlsW/xw91ATJPXe6Qx5NHUs9Kv0/qy+M7id
	 4+pDD25WvU72OmoIoJHZLVxVy3hmhBp3jHu3bHXp3RN5sGnpj2//kulM+BPVdM/A/Yzc3
	 AoxiK3mgEaSvc7WGYtw6iY+2LYg5szlEK1a4UVZXDWWkdLXzZgxnkaiPcmMXxA5uTYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kytFELwC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="ixRRXx/8";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EEED606A32E
	for <linux-block@vger.kernel.org>; Tue,  1 Dec 2026 15:57:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EEED606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kytFELwC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ixRRXx/8
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7u2T2102889
	for <linux-block@vger.kernel.org>; Tue, 1 Dec 2026 15:57:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OZ8XNeug5aja6CKCBbQUT8VJWCRc3AJiWFAAhW5Qnxc=; b=kytFELwCTj12D+IP
	rhmZNa2bsi9aCziQO3Nqn38yZch6uPcXphw9z5limQ9qmaQPVtWl58ByI1Lmo1KQ
	OP9R0U8aciedvCPnqsw79TaLqgZsO7jYj+OPl37C59FBX1buxBit7Wd6eenEQ6ZJ
	3N47eQfg+vQvoP1LVwgOSKNXaauQYnWWdOLvPJLAtoyfBZmFZWmD/5DBU2XZrp8M
	9NwIkuap3FnSrRi3R2HT2fSOr9VoiBawXsl/ZhgcRqA+A2nhZCOssTlN/rNZfGvH
	m4fLrjmSVpCHu0Z0V4HRzxFgeDrbqfYkZHUpbuF/MseBIECnCuO6QQj0nQqNYrXQ
	Hi2JsA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qn4tnut-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-block@vger.kernel.org>; Tue, 01 Dec 2026 15:57:20 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-30bcb065bfdso11764952eec.0
        for <linux-block@vger.kernel.org>; Tue, 01 Dec 2026 07:57:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796140639; x=1796745439; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OZ8XNeug5aja6CKCBbQUT8VJWCRc3AJiWFAAhW5Qnxc=;
        b=ixRRXx/830B03xLtjMKeJzWuRqn1ugorhsRV5C2dypELUqBzSJ0WU+CJeSFGpz7Up6
         F4+D+MH++LwSkd7+pRI8ojYk73vH5BRknIlzNiHavMMJqqvZsrNXPFbe+aH/nkxLJaLK
         oLrpY5J0pWzul7idZdVNOcazHOwb5yDg2loVdsnNXoNVC1//+aVVEibCCJUZfGwxjqeU
         TMtOAAprveDEa0NglcgAACtT03fdxB9B+ZxwLp2xr1XuzNzzIeQM0Tk/q5UOmVY51CHJ
         lG5kfDQtGub+AFzL98RqaToRnB47u/H0uhDRzxSu2cbx0iCklD76l9NDEPWvIY7EvIdH
         zL/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140639; x=1796745439;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OZ8XNeug5aja6CKCBbQUT8VJWCRc3AJiWFAAhW5Qnxc=;
        b=uxdrEQ7tPdICoVFYAFbgtT9HwOefuZviH2ZC+XU59YajA+jOgJaRDs9H9aX0bexddg
         Q/9XZAlX8Q7IJk1LTHclKr/pV7JQxMVVxZwpd6Q7pb1VVQxSlSLql3yyVm03iMDjSdvU
         OL+GpOF7/Wj03M5c1U6AYGviKJhfG2aaF+LvHZy8On2nkNj8qxTPrbhtWOrnvSTHFUl9
         0ufifoCyNY5dRHqktP1TLJmq5FqYomJEiQWXa9zNjjDvHXAqXZ8YxSA2o1BFcciRaYsE
         8FyobrEbQOF+kws0oHsQQgLVCU1t7qKbamznsxml1AgS2IFN7Uzcu95PJ29mHvJAv6F0
         34Eg==
X-Forwarded-Encrypted: i=1; AL+hErEOvc3wCyP2LfCMNGxwqGoWHdxl383iKscj8Yi0CsWRSHGOxc68CPs/9xUMueu0VFk2cdjDosE2Z7S0RQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9YtcEdBCCHlMpmeg+4PiFX7KmiwsgAi8NkJHGcxlP0eaYAzJ/+
	nmEsmtypMxeqUTSX2BNiPTMWRrtuEq/jIxKGPGdqI2+IN4Uz7bBCVKP9Buh1cytzNJ3Yk8Ujfm9
	WS6G0ecuAH8hlIuJCLQl91CrE6+8KuX3IQT3vhSyOS2iO9j+omRtsPKmAIEWEnUkUPw==
X-Gm-Gg: AZFdTZemRX4LEPosktp97pJqvj9I3C8q2aypHrUDjhonfbL6jAt27T8X+NyYaGiiR/V
	n6itwdy13xCC4TF09JKxlydd7a8shxZ7lWb2XFXdHlisTWMOmTh0+fuYok5MdjMlR76Xkyo7hXV
	5n8It0l5pKzI/0t0ucUcJDHIygmOXguWm9+xtppUsnF0NBdO6F86CDwAkRC0yJj16X/bKh87IJl
	jkjInY0S5MvvesYeCC9GxpshJt9sDc/5xO+olz07B3CkG6ZB3FcHrejNUQQSyT9u61weCnpwhGX
	tZvPyppI1f96pgWBMdgYeTCAvthbhrsBG22s9H3PG6pqGCe8BgMdwoq96h7KKQvlxYoIKEjEAmk
	FqJ8terzFMcF/9zCGWryECL8hA5vaU+4LEtgAegfQwR9fWmOicjgut0TjcRB/8OQ6MHwE/RQyqq
	Tojw==
X-Received: by 2002:a05:7301:241b:b0:386:b526:24d2 with SMTP id 5a478bee46e88-386b52636aemr28144148eec.41.1796140639254;
        Tue, 01 Dec 2026 07:57:19 -0800 (PST)
X-Received: by 2002:a05:7301:241b:b0:386:b526:24d2 with SMTP id 5a478bee46e88-386b52636aemr28144100eec.41.1796140638491;
        Tue, 01 Dec 2026 07:57:18 -0800 (PST)
Received: from [192.168.1.8] ([122.177.246.50])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38707b612cbsm45128901eec.4.2026.12.01.07.57.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 07:57:18 -0800 (PST)
Message-ID: <7cf2d678-6785-49f4-85df-a3fcf4741405@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 21:27:10 +0530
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
Subject: Re: [PATCH v2 2/2] scsi: ufs: core: Do not recover the link
 concurrently with a PM callback
To: Peter Wang <peter.wang@mediatek.com>, Stanley Jhu
 <stanleyjhu@google.com>,
        linux-scsi@vger.kernel.org, "Martin K. Petersen" <mkp@kernel.org>
Cc: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
        Bart Van Assche <bvanassche@acm.org>,
        Alim Akhtar <alim.akhtar@samsung.com>, Bean Huo <beanhuo@micron.com>,
        Brian Kao <powenkao@google.com>, Can Guo <can.guo@oss.qualcomm.com>,
        "Bao D. Nguyen"
 <quic_nguyenb@quicinc.com>,
        Hongjie Fang <hongjiefang@asrmicro.com>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>,
        Hoyoung Seo <hy50.seo@samsung.com>, John Garry <john.garry@linux.dev>,
        Hyeoncheol Jeong <hyenc.jeong@samsung.com>,
        Jens Axboe <axboe@kernel.dk>,
        "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
        linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261113111202.3551341-1-stanleyjhu@google.com>
 <20261113111202.3551341-3-stanleyjhu@google.com>
 <77e60c6e52705b3abd97d72ab3a766a5e6ba229e.camel@mediatek.com>
Content-Language: en-US
From: Manish Pandey <manish.pandey@oss.qualcomm.com>
In-Reply-To: <77e60c6e52705b3abd97d72ab3a766a5e6ba229e.camel@mediatek.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MyBTYWx0ZWRfX3n9rN8GmyNJJ
 nF2NyelZy2L75YULI59LzVZtJb9hwwrX6A+6apydeOut7IACbQV33+73de6CB+6G1EolX7woW2u
 7PSrRB2xjOC38IDKcq4u7QLGhsbMqKY/Rv3b1Odj6iqa4wJ7zGohzBB/mKe+VHfZindeWz23ndd
 FWpY5m3jLJWBOL99fDo3TvP/4WgCDPWPNxyeuq9DWSZTYmjxtoDoDjWvCBzFS8dsgJTcaidnA4+
 JiiZe3v0fW662CuM3aPXFTYxsSDcshd3f/n6zJDYJvowCQBwqESnhgPkKLxtgjmj/R5CG4OB4Gl
 67WjqAloyzttDxfBaBUQLNH7shN5xQWnm5MZ2UQ6KVJ15nnpJRamRgy4UmfjZD8p0yaeh0PVJtY
 mLnvXIbzwaDh60Gbg8/b8lmsmESb1UP1Oh66lxRNrMT4+iIwSsjw3ExU9VIIbGVAsAU53sZWn/s
 3uHa7QpB3otf1A+mTTA==
X-Authority-Analysis: v=2.4 cv=JoBkP84C c=1 sm=1 tr=0 ts=6b0eee60 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=k4niG6xp1VCxvVHM/Mvj1Q==:17
 a=hN65tFJlujthaZ5p:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=1XWaLZrsAAAA:8 a=CmJMYcYKsVcbLq2nu0IA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MyBTYWx0ZWRfX1F5nzyvl3P+U
 +ySo8xyqLbXHXONAQ8oYLRK+qcL6X1J2Dw3sFn5xvWQwYwlS+EqVCRzKc5B6mmhqX5pwjkRlW6z
 eQlYHGaLaMMQ8qKR0Z1xoRtuvjp8MUg=
X-Proofpoint-GUID: 2YxJ_92b8K0xMogTZMiU8I1m0VbvFGms
X-Proofpoint-ORIG-GUID: 2YxJ_92b8K0xMogTZMiU8I1m0VbvFGms
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 clxscore=1011
 phishscore=0 suspectscore=0 spamscore=0 bulkscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010063

Hi Stanley,

This fix is helping as far as it goes with
ufshcd_err_handler Vs __ufshcd_wl_resume

but there is a second, structurally identical bypass that the commit 
didn't touch, in ufshcd_eh_host_reset_handler()
(the SCSI .eh_host_reset_handler callback),

  static int ufshcd_eh_host_reset_handler(struct scsi_cmnd *cmd)
   {
         ...
         if (hba->pm_op_in_progress) {
                 if (ufshcd_link_recovery(hba))
                         err = FAILED;
                 return err;
         }
         ...
   }

This has exactly the same shape:
it calls ufshcd_link_recovery(hba) directly, without taking
hba->host_sem and without going through ufshcd_err_handling_prepare() / 
ufshcd_rpm_get_sync().

Also i would like to know what is the plan for Stable kernels Like
kernel 6.18 ? As same issue is observed there also.

Thanks
Manish

On 16-11-2026 18:23, Peter Wang wrote:
> On Fri, 2026-11-13 at 19:12 +0800, Stanley Jhu wrote:
>> From: Brian Kao <powenkao@google.com>
>>
>> ufshcd_set_dev_pwr_mode() now recovers the link after a START STOP
>> UNIT timeout. ufshcd_err_handler() must not recover the link while a
>> PM callback runs. Its pm_op_in_progress branch still does so when a
>> fatal UIC error arrives during that recovery.
>>
> 
> Hi Stanley,
> 
> Could we just add a check to prevent the concurrency issue
> in ufshcd_link_recovery?
> 
> --- a/drivers/ufs/core/ufshcd.c
> +++ b/drivers/ufs/core/ufshcd.c
> @@ -1,10 +1,16 @@
>   int ufshcd_link_recovery(struct ufs_hba *hba)
>   {
>   	int ret;
>   	unsigned long flags;
>   
>   	spin_lock_irqsave(hba->host->host_lock, flags);
> +	if (ufshcd_eh_in_progress(hba)) {
> +		spin_unlock_irqrestore(hba->host->host_lock, flags);
> +		dev_info(hba->dev, "%s: link recovery already in
> progress, skipping\n",
> +			 __func__);
> +		return -EBUSY;
> +	}
>   	hba->ufshcd_state = UFSHCD_STATE_RESET;
>   	ufshcd_set_eh_in_progress(hba);
>   	spin_unlock_irqrestore(hba->host->host_lock, flags);
> 
> 
> 
>> @@ -7074,23 +7074,6 @@ static void ufshcd_err_handler(struct
>> work_struct *work)
>>   		 hba->saved_uic_err, hba->force_reset,
>>   		 ufshcd_is_link_broken(hba) ? "; link is broken" :
>> "");
>>   
>> -	if (hba->ufs_device_wlun) {
>> -		/*
>> -		 * Use ufshcd_rpm_get_noresume() here to safely
>> perform link
>> -		 * recovery even if an error occurs during runtime
>> suspend or
>> -		 * runtime resume. This avoids potential deadlocks
>> that could
>> -		 * happen if we tried to resume the device while a
>> PM operation
>> -		 * is already in progress.
>> -		 */
>> -		ufshcd_rpm_get_noresume(hba);
>> -		if (hba->pm_op_in_progress) {
>> -			ufshcd_link_recovery(hba);
>> -			ufshcd_rpm_put(hba);
>> -			return;
>> -		}
>> -		ufshcd_rpm_put(hba);
>> -	}
>> -
>>
> 
> This section of code is used when a UIC error occurs
> before SSU is sent.
> 
> Because the error handler uses link recovery, it will
> recover from the error quickly rather than waiting for
> the 10s SSU timeout. The end user will feel lag because
> the I/O cannot resume for 10s.
> 
> Thanks
> Peter

