Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797885859;
	b=OHfSv5TA/m0KyHX/pwQzxAkfbi0reu1SpWgFGCaAAmsi17W8hr8TZudk/BxLwQLMJeKg
	 rRLvkjVDUp+R0HlZoc7Vn69CeKgKBTKf691vioC2XZlCT/RiAfKb596ACTKaCdG7Znc0b
	 bCAlK5jI+jsC/kah1b8gre5p6fMRRoqKkcEVUZ+aLlX1/5yFiHLcu/1FIOhFp4Pt9jYf+
	 oBxme0/VoDCzhccsVu6iWSL24eBwTi2M5Ter97icplGdeeWEZ9LAwX61rMWXMZ20sF1wP
	 AY/SzT6hieom9kKqSDGr9SeXH/AsZ2o16yckeWnfkcksJlvzpHk9cJSimKPsZfWFhEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797885859;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=o5GmArdqu/w74z76XYpRdPOXp5yEwd46Tg7MJNJB4ng=;
	b=RnmuVXd+lHSOS1QftzX21j7zMOmUApClamrrlmEUzlrCzYSKrBI0wKsD4XhPWSuAI3xz
	 rBVcI1RGLD8LOgoLsAsZmbMtVZ8nsD8RiUaLS7ViJs37uNm/s+hfMX0FSAyP6hlxVYvNk
	 dc86XYoTcEIx9QwOLKOk6c1KHrHBlWyruuHkxrYGMgI66zpTmHPvpjTjSlUrm/lnamM3R
	 M5I144zJ7P0bYBR+jiX/yO8qHq+COtbgdhVua8SGcjMafkNONgDeRXnZjMY63AnD2H1Rt
	 5WIK5tLwiQzsLGcWKR0sKi2RtOaHeJHgkMBlRs63pscGM3cYkVPJx4St8ju6kNDCmwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=aHjRPheK;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="Le+r/n9n";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 953DB606A31A
	for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 20:44:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 953DB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=aHjRPheK;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Le+r/n9n
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797885857;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=o5GmArdqu/w74z76XYpRdPOXp5yEwd46Tg7MJNJB4ng=;
	b=aHjRPheK3JQTOQU5FkqAcMgANaT18CDXJ8vAqpAz8l92TZTFRXUvtJeXEqjiNPINvMx+z8
	t+eQaFUm/fsVWjlYrKySrE4Ifa7gfXKjbdS3MZCxe5tpnqjxzzWNHov9+43EddUbJqJkD8
	VvuTr6fEDH1PH5lPYb9o2LDw92XLMKc=
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-5-B5nxgYrdOqCO4n1ICn72Sg-1; Mon, 21 Dec 2026 20:44:15 +0000
X-MC-Unique: B5nxgYrdOqCO4n1ICn72Sg-1
X-Mimecast-MFC-AGG-ID: B5nxgYrdOqCO4n1ICn72Sg_1797885855
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38acecf9349so284499eec.0
        for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 12:44:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797885854; x=1798490654; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=o5GmArdqu/w74z76XYpRdPOXp5yEwd46Tg7MJNJB4ng=;
        b=Le+r/n9nCrSAxo5oNO3yGoyD1+ADnq+oPt+fL3vA0nkRt7oeSagUg92HqmPUgQdVj2
         Z/qQj9PWEpS8tCdjYd4dvqoE9uMmEXSExHBR0XhVADEtf/pqqsx4Qzyb7oOWhW19FbP1
         6oqXXpfkJbjJEL0ohgqoWyjdygUEcXFkSB6J+qNbGv3kf3FGmQmCvPOzYBPnlvOZ9ra/
         SHCCkCcHWZCLAR1d6ecPShuCgdhe1ECJO1asI6B8JP41svvB/X2Xn01XmOIPt4USJkUL
         hNVLYfjQpJQM/YsVLN5WASXn61RQ7LoSU+jicJ/zLF9Nacbd62bgLo91a0FmJorfpDif
         mqvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797885854; x=1798490654;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o5GmArdqu/w74z76XYpRdPOXp5yEwd46Tg7MJNJB4ng=;
        b=cKnc43oP4fw+eu65DJ+JeKoT6Pbtu+BrmJ54idu6HCvDaIZyCGXUY983WwTbfN/jZN
         O7d3PHCL2TpKnD0UVN4ZsfHhvQW2yMFKO4XhRUZMSeUj+fSWropZE0Qb5YDjICD6XbdM
         IlP9GHiOyLR+/Cwxn1oD9eKbSNo8N3HwCHUt/REH9ownXyFeXyh/vsg7mqavnxeGZoKV
         PfzsuZw6M464QL99SnLOCDkX9OzS56Jt7OFCxraQ8IwGmDl7pMzHYVODTn4fM2jAFPgc
         bETBXi39GA3VFDs1b/NeYaNdcUb6kAEFTJCtYHF4xNldJRgqyHE4zVz+ilwt4nrFERbY
         E8nQ==
X-Forwarded-Encrypted: i=1; AL+hErGk0p6EPaAUd3eFmUc9DiYrYIgGe7FSrvYGJz3UJajS8yX+MHEFcZY/ArBEAIL029sQrsF2SKLeeBWsceVsGFY=@vger.kernel.org
X-Gm-Message-State: AB4q+uF9xoHH6kky0OQaRpHmoXPPEBBwM17h6TUKmfAogddR0oWkFUFZ
	5BVZm1ZnsFaCbkS5J8rZ4JoQAdOnDHeWEr0ueeFl4RwwPEHWlqUKa/q25x/cxXOdyJ9oMeHgv06
	pKhgDzQC6N2gUb/RlQIbLYjc3/zCZ4ScxjEb54njMLYL7cCE+Zh26RupkJ9zXTik2IRej
X-Gm-Gg: AZFdTZd7E++3kan2yFVm9l+wYXaU0RWSsvvyNThoiXnL+fcnSORG4ntwep/oXWn4a8o
	icO4QK1zkUK9+/YdKNRMyl6YLPbyWwT5m+D3vCdng3Hm/R65SyTVBOC769spMzYe/PPtR2vfy/u
	AZfcqnitIdoEnhwXE5tOuX45suVCJWEYOB0BgI7CHAmHGi39Y7FixAmty9/3cIp8w3xhECepD+y
	IvxGKDIqqnn4J0+xro4JIxDS0xAn3x2/Z5kq5TqoNuitSJjKsJt8qnt4IYNmceM6oQcMOvrXMcX
	K1Ezz8LfMyTr2w16m8ZyT0M4Bzdk+Hk8Er0FUyGX+uPS+TdMDg50n8ZCY3hScs+qbgN8hMWouRM
	BgW4tgaLHs4kJi9MgH1IeEk/FUHewZGyn5bdy6snL9sFY87AXDF8m6kd/pVQ=
X-Received: by 2002:a05:7300:7c10:b0:38a:65f0:2bc with SMTP id 5a478bee46e88-38a9cfd8fd5mr12660072eec.30.1797885854457;
        Mon, 21 Dec 2026 12:44:14 -0800 (PST)
X-Received: by 2002:a05:7300:7c10:b0:38a:65f0:2bc with SMTP id 5a478bee46e88-38a9cfd8fd5mr12660029eec.30.1797885853894;
        Mon, 21 Dec 2026 12:44:13 -0800 (PST)
Received: from redhat.com ([2405:201:6012:7863:e8ed:cf86:c15c:eff8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a2ffc12sm28878104eec.7.2026.12.21.12.44.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 12:44:13 -0800 (PST)
Date: Tue, 22 Dec 2026 02:14:06 +0530
From: Utkarsh Singh <utsingh@redhat.com>
To: Ming Lei <tom.leiming@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, Ming Lei <ming.lei@clyso.com>,
	linux-block@vger.kernel.org,
	Caleb Sander Mateos <csander@purestorage.com>,
	Yoav Cohen <yoav@nvidia.com>, Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH V2 0/4] ublk: support logical block size bigger than
 PAGE_SIZE
Message-ID: <aymPluwa7T45t6rN@redhat.com>
References: <20261209044821.1293652-1-tom.leiming@gmail.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <20261209044821.1293652-1-tom.leiming@gmail.com>

On Wed, Dec 09, 2026 at 05:48:14AM +0100, Ming Lei wrote:
>From: Ming Lei <ming.lei@clyso.com>
>
>Hi Jens,
>
>The block layer has supported logical block size bigger than PAGE_SIZE
>since v6.15, up to 64K if the kernel is built with transparent hugepage,
>but ublk still rejects logical_bs_shift > PAGE_SHIFT.

Tested the full series on x86_64 (8 CPUs, 7.4.0-rc2 based kernel with 
THP enabled):

  - Patches 1-2 (rq_affinity): test_generic_19.sh PASS. Verified via
    ftrace that with rq_affinity=2 all completions land on the
    submitting CPU, not the queue thread's. Multi-queue stress (4 queues,
    4 fio jobs, randrw, crc32c verify, 15s) also passed.

  - Patches 3-4 (large block size): test_params_01.sh PASS.
    UBLK_F_LARGE_BLOCK_SIZE advertised in features. Created a live 64K
    logical block loop device via ublksrv and ran fio randwrite+verify
    (64k bs, crc32c, 256M) successfully.

Tested-by: Utkarsh Singh <utsingh@redhat.com>

>
>Patches 1-2 are Yoav's "ublk: honor rq_affinity on request completion"
>V4[1], which takes feature bit 21 and hasn't landed yet. They are
>included here so that both feature flags are allocated in order. Patch 1
>is rebased over the short completion fixes and the quiesce cancel
>change, without any change to the lines it adds or removes.
>
>Patch 3 follows the block layer limit, makes sure that max_sectors
>covers both one page and one logical block, and adds the read-only
>feature flag UBLK_F_LARGE_BLOCK_SIZE so that userspace can tell if the
>limit is followed before setting parameters.
>
>Patch 4 covers the logical block size limits in the SET_PARAMS selftest,
>and teaches 'kublk features' about the new flag.
>
>The series is on top of "ublk: fix completion of short READ/WRITE" V4.
>
>V2:
>	- include Yoav's rq_affinity patches and move
>	  UBLK_F_LARGE_BLOCK_SIZE to bit 22, since bit 21 is used by
>	  UBLK_F_SUPPORT_RQ_AFFINITY (Caleb Sander Mateos)
>	- fold the two max_sectors checks into one in patch 3 (Caleb
>	  Sander Mateos). The PAGE_SECTORS floor can't be dropped:
>	  logical_bs_shift may be as small as 9, and then max_sectors
>	  less than PAGE_SECTORS triggers the WARN_ON_ONCE() on
>	  max_hw_sectors in blk_validate_limits()
>	- cover max_sectors smaller than one page in patch 4
>
>V1: https://lore.kernel.org/linux-block/20261208102350.744321-1-tom.leiming@gmail.com/
>
>[1] https://lore.kernel.org/linux-block/20261028131829.45803-1-yoav@nvidia.com/
>
>Thanks,
>Ming
>
>Ming Lei (2):
>  ublk: allow logical block size up to BLK_MAX_BLOCK_SIZE
>  selftests: ublk: cover logical block size limits in SET_PARAMS
>
>Yoav Cohen (2):
>  ublk: honor rq_affinity on request completion
>  selftests: ublk: add rq_affinity test
>
> drivers/block/ublk_drv.c                      | 87 +++++++++++++++----
> include/uapi/linux/ublk_cmd.h                 | 18 ++++
> tools/testing/selftests/ublk/Makefile         |  1 +
> tools/testing/selftests/ublk/kublk.c          |  7 +-
> .../testing/selftests/ublk/test_generic_19.sh | 49 +++++++++++
> .../testing/selftests/ublk/test_params_01.sh  | 27 ++++++
> 6 files changed, 173 insertions(+), 16 deletions(-)
> create mode 100755 tools/testing/selftests/ublk/test_generic_19.sh
>
>
>base-commit: 537338f3ca7edc90776bd6d48cb4b38dc3da7aee
>prerequisite-patch-id: 46482a779de204cd0fe467f09e49cffcdf10364e
>prerequisite-patch-id: 5f94901c47a7222350bcb64862a84b0f1de7b966
>prerequisite-patch-id: c94841b21d9fd1e78dd4c6a1fd8fc7a74bf8dab6
>prerequisite-patch-id: 182ae5059fed7a64089dff8ea56cc6d41a466b48
>prerequisite-patch-id: 8da03edddb06ad0bcdf478c3c9dfe6eaae0566cd
>-- 
>2.56.1
>
>
