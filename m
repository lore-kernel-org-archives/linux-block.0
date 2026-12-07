Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636091;
	b=lQ5/57T1SbdpORnpA70Dh2WukMcrGqPMca/cpy7qY9tDQiAsLmlUl9P+zqkG6cbQsktx
	 g4qLnfv0taf9BPvWvzlo8zDv+OryNgN8ujBwSOlr1i+F2AyjPLlcg2Ot56p2H38IKgTR/
	 3xMaNX3JWBhKVB9qpml4W1qSwBI+WL7chuoT+ssg4k8zU+TIe0i+UHYIzEPpfE2tHi2z+
	 jfuEpfrNfIRrcy8Md9TmjDY57cCzMiz2hYLuXf+g5DuzqxWHvwBs76hYqvZhaspJzT8Wi
	 quXPAWnOx5GKYOP7KVT2mBfXAzUVmPswjV27n6VuZAzLJlkrYpjG1tYMZsVXQd72wLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636091;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2iCe3KpMwofgM8w+m6vxemgVGXQO8GMgq250OdDaA0c=;
	b=w0MnO9bO/QPl3YUUy7Rvbe3GUiZSXtWlYLzf65mud3VsSBsJoYoKfld4DHo2rkR+g+Cd
	 Zmz+E7zAOWKGdk0uuJCuHZgYMObXrRXnm63FjNmCPiWQndAPndMf8OruNlINBPCfrP5n5
	 Vv1HL3jLzoyt3Qd5NMwdTWd8qC5bh6bxTgjmaL18W8dtmNZRIej6l1gLG0FCJB4RUlZcQ
	 0/+/xPeL6QOM/9wc2EpPvdFZs4mMNj/ayNzd09hoc1wc5iOIshNlK42UfmDWBfkb+3KmR
	 QtOieuE27b5tOwZ0rn+f9ykTZvaLU34a8TnQUHEZjyNksNhg6XsN9lSj5oNuXIpqwFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=RDpOwIaB;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62DAC606A31D
	for <linux-block@vger.kernel.org>; Mon,  7 Dec 2026 09:34:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62DAC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=RDpOwIaB
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B770IPk1501094;
	Mon, 7 Dec 2026 09:34:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=2iCe3KpMwofgM8w+m6vxemgVGXQO8GMgq250OdDaA
	0c=; b=RDpOwIaBkqhKjyfemOU7gARwIvRyeXpd3Jr4Vhr0daIPNCFaw+wllnw7W
	ifJC/qO14oZ4rE2srwBhawGbMrPO3H/QF9R40P04TzdCbV/aeFoctpgUY4PR1/r/
	a+PWFXp4/hCal6eceG62XaO97fSXkJBUk+CkmYqebhQwCxay8JvhAJlueOwlEUwl
	KG2pPuV4s9WQ3FPmysZ1di+zOVxbaxIb8JFwpUfXfypHDoT+9R2AOXH1blW03Ndc
	07WCFzAPEtNx/r7+Ury9rkj+xRbJo6lcpa4auSTj0yLQfw1dFmjJOrPji/4HB6Jm
	eoYfPCcL1Cb4rjdkWBSf/S/6UJwMg==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab3r0yy-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 09:34:40 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76nirp3226640;
	Mon, 7 Dec 2026 09:34:39 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcxeh4em2-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 09:34:39 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B79Ybm139059904
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 09:34:38 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B919758059;
	Mon,  7 Dec 2026 09:34:37 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1458D58066;
	Mon,  7 Dec 2026 09:34:33 +0000 (GMT)
Received: from li-a84c74cc-2b13-11b2-a85c-acdd023f0674.bl1-in.ibm.com (unknown [9.123.7.57])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 09:34:32 +0000 (GMT)
From: Nilay Shroff <nilay@linux.ibm.com>
To: axboe@kernel.dk, bvanassche@acm.org, hch@lst.de, kbusch@kernel.org,
        hare@kernel.org, mt4022@columbia.edu, mkhalfella@purestorage.com,
        josef@toxicpanda.com, tom.leiming@gmail.com, gjoyce@linux.ibm.com
Cc: linux-block@vger.kernel.org, Nilay Shroff <nilay@linux.ibm.com>
Subject: [PATCH v2 0/4] block: remove RCU protection and add context annotation
Date: Mon,  7 Dec 2026 15:02:04 +0530
Message-ID: <20261207093421.2548886-6-nilay@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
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
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNyBTYWx0ZWRfX8hlfPqoExUcm
 H7unlIIQGrj+xYLcC1uSQYuKJ3PS8RpHLBKklWQ1vIOIkhYe8abjoxDSlExCLxGKu6PaV/hHmKz
 5gTTqDRI8opqDweFVBLD73Hv/g25mXzGZNjEf+/4B1b8EZBwg2GlAWuY/Yi9TZ7TzlbhBnsGo/7
 ds4OuTxINa78LfOnN5duR6PLTkWAgdXdeG6Dj5L2mg/Gt3BeZFJBZbbdaw2xpmguT2GCaKXmvKj
 DvRwOrn1MeIHj7PDgArKfVTeCvOAt/owWAyZrpF34scxDKfLLiN6+4zvXT5RQQwR/XXSHVm78Fl
 j/ha8xAWHeIt2LR2X0VsPZOqoiZKygaFuPfbAfU0hoJ4ascsEIZH3Td3ImbSvGyotKfg3sZ+woS
 /dBFmmTPOzhlBOgwoaq/f3v8elXau7kEL3i7QKCCYOlJm4dbrIUQkaVv7/3FZ6XCanavf2qfmRp
 rV6Fr4/bcvD9CacOohQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNyBTYWx0ZWRfX3YNDqPMuxLqT
 gY+lAhMf0JRzZloTWUliQuEekUrQ6CwuxPbK0GGKrngDEKWN54aoxqgTtpWCv6JQlUwrGy6Ce13
 VMRWXUkfNWQB5bE4G1VHxKKADZ65K+g=
X-Proofpoint-GUID: 0wFEi2KmTEkG7B5l6aQHULKj6RTlBUlG
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b167db0 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=qS3aW3Pyk9Z_jKbn3KQA:9
X-Proofpoint-ORIG-GUID: CH46O3R-rPnV4vuymsLxh5ggueOz6Mi0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070027

Hi,

This series removes RCU protection for set->tag_list, as access to
the list is now serialized using set->quiesce_lock. Both list
traversal and modification are protected by the appropriate locks,
making RCU protection unnecessary.

The series also removes the unused blk_mq_free_sched_res_batch()
function and its declaration.

Third patch in the series adds context annotations to struct
blk_mq_tag_set and relevant functions to document the locking
requirements for set->tag_list and set->quiesce_depth. 

And the last patch then address locking requirements for the
set->update_nr_hwq_lock.

Thanks!

Changes from v1:
  - Clarify in the commit message for patch 3 that the Clang context
    analyzer treats passing &tag_list to list_() APIs as read access.
    Consequently, annotating tag_list with both tag_list_lock and
    quiesce_lock does not allow the analyzer to enforce the requirement
    that both locks must be held when list_() APIs modify the list.
    (Bart Van Assche)

  - Remove the __context_unsafe() annotation from blk_mq_alloc_tag_set(), 
    as it prevents the context analyzer from analyzing the entire
    function. Instead, move initialization of set->tag_list and
    set->quiesce_depth into a context_unsafe(...) statement expression
    to avoid false-positive warnings when initializing these
    lock-guarded fields. (Bart Van Assche)

  - Update the kernel-doc comments for @tag_list_lock and @quiesce_lock
    to accurately reflect the locking requirements. (Bart Van Assche)

  - Add patch 4 to document the locking requirements for 
    set->update_nr_hwq_lock using context annotations. (Bart Van Assche)

Link to v1: https://lore.kernel.org/all/20261203152318.654390-5-nilay@linux.ibm.com/
    
Nilay Shroff (4):
  block: remove RCU protection for tag_set_list
  block: remove unused blk_mq_free_sched_res_batch()
  block: add context annotations for tag_list_lock and quiesce_lock
  block: add context annotations for update_nr_hwq_lock

 block/blk-mq-sched.c   | 29 ++---------------------------
 block/blk-mq-sched.h   | 10 ++++++----
 block/blk-mq.c         | 36 ++++++++++++++++++++++--------------
 block/blk-sysfs.c      |  8 ++++++--
 block/blk.h            |  6 ++++--
 block/elevator.c       |  1 +
 include/linux/blk-mq.h | 15 +++++++++++----
 7 files changed, 52 insertions(+), 53 deletions(-)


base-commit: 348d25516523c3edfec477d56abde2b2491dbf9d
-- 
2.53.0

