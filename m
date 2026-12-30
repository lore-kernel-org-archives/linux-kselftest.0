Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622301;
	b=AIyF3A9imuFtSxFqCMfMCVXqwumxZv8JFhEVRJw6l2qkmayRq+KthxTbIYtpwMLpq1wI
	 71bUlNKSMCjIRDNgh6jjeeKGpYe5HAwkXcaIEMXTxS3N9QQ/RFtzeDh6VmjwSTyUrFIA2
	 E6Yeyg8DAAAM05xNuNlkp5vIvnIxaaryAQR9ETQK2rcq1mAH8iyDG0uunbsmTLKwk/AGc
	 l76tvd4D7+7izw0JihPre4F7w46u6C7oRdhIK2xWNIwNSkTvk2hAqDrsG+jvUvscCd31W
	 9mTY+VHGe7OBhssNMMt/9Z93nsvfD/6pnpgPVAim+kALTlhum4y5Qndi+rjBU8zYoqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622301;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=zvW8uYLlfV2S30bpkdnIjsOd25arC+q6wZzQdJN6jn0=;
	b=QAk1eO1LJOaxhSBMmG0OjOkkAHLlh95FIE8KggJANwtmNA0M9z7+s0v+EbyIok8R7RPf
	 9ApbmCiMnqvcEfVTBl0Taa/GnEhFLpvSiglCFjZjFNkox9O+DpTEapHOH2qnQ1MQFZrnX
	 rGAGXzml8pFDe8G3a9k7PPP7XUHf6y8pr/wzKSEEPTEGyETfZAQ4I7wniTRy4v5Fmt+T8
	 4GOloCeKQxpzCho2eUHJ9+d3sJnqS3tmCL/Vm8lgsPVehh9ejqDgDWxMzaMyyvx/IQFmq
	 ysNzWbYKI8jN+QWOHKX++///pBXCUZ97nLyiVqKMFtLParYPv7nl6f50XCA50TlVjMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=B4Hlf+n2;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ZRKtDiOe;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F07EC606A335
	for <linux-kselftest@vger.kernel.org>; Wed, 30 Dec 2026 09:18:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F07EC606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=B4Hlf+n2;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ZRKtDiOe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798622300;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=zvW8uYLlfV2S30bpkdnIjsOd25arC+q6wZzQdJN6jn0=;
	b=B4Hlf+n2m0wbtkDD3C8PiKDIkCBbvK3DoM14DRhuF6xcM/sFqGCkWcxlqBdlRTP/X7t9rt
	GbYBuLOCC7+mk6lVxfzCvKW1DwTNP8uMGwum+zGhI+k4aUTZltZQNF8TVAQUc2dwZYv4L6
	w/ybcsYpxkibEgnJmc8hxAlh3ea4tHE=
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com
 [209.85.215.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-711-q_gGYsp7O0yBYPOYvzR-IA-1; Wed, 30 Dec 2026 09:18:18 +0000
X-MC-Unique: q_gGYsp7O0yBYPOYvzR-IA-1
X-Mimecast-MFC-AGG-ID: q_gGYsp7O0yBYPOYvzR-IA_1798622297
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce19537cccdso3201388a12.2
        for <linux-kselftest@vger.kernel.org>; Wed, 30 Dec 2026 01:18:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798622297; x=1799227097; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zvW8uYLlfV2S30bpkdnIjsOd25arC+q6wZzQdJN6jn0=;
        b=ZRKtDiOeBHY7AIy/G+ydQrC0rxEuG+b30JbhF5tZvEz8876TE27Ifrhl1aiUsNyWPo
         1xb1154TOUyS7ZGScPgGS0pz23suwD1qS4wIDumWa71Yn4QR3TtnngmMPtiko/GINHZa
         o+scophsJpB8+1s3NzngXX7nRHrmuFSnNwvGPwSHBXsS4ANIAMttQSwZD4RiXE8tYioc
         GFMm5gnKeN4cPsLETuDVZw3O+uftYfBYrfKSjeofN5Bviuca+aH2J25HeTQa1Ox7Qr5a
         NiUspyYkhPdbEanPuBLFAQBX2IhOV8yOKPRE6uEauTcqxHWPFjZ3wp0nXg2cojvwJC7x
         lcGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622297; x=1799227097;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zvW8uYLlfV2S30bpkdnIjsOd25arC+q6wZzQdJN6jn0=;
        b=CmkNWRfnmWAbG/rAgoeZYvcidlk+tiV4D0iUvB1TfoaEVFMMjvNpnlFqe/6dBdwXfE
         nl8MuTwqCidoAsM/MGpNxNOp0I8jb408KKoKJTmeVWhMYPbcAcKN9b34r3SOHRMXwYCw
         5qKRs/fM+Cy8Tc5t/onSVHri2bKkq7jVadqIzGaTobUYBoAM1wcUkV9S8Mp1MdNdQRl3
         6/O8VYHiw80vml/GbXvsAPX8oYCqebsiGmwUDExPIlDkQYIRWlCaFICAHrGc4GDwngNI
         LClXstyNcrVq279NNZMaJn3AZkj5bp0M5iKXtIh8VlmC5no5mPFZdeQSKpqyKiGzEA/O
         dWFQ==
X-Forwarded-Encrypted: i=1; AL+hErGv57QSFxwaxBugfHae2Wp5feNd0MV7vg7WcoW4i+yN/g+XTNqbCHeThRfIExMdK+1Hx7gzZXX22X0Bv0GVe00=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1MMr1KjZhoj4MkpcMTv5suQ8tcJOn+1dtejGD4FD5uaxTb6aQ
	78TxYSfcTazxHoAtDyQstInc0ItlVLCdv90yYBvTy5Z1y213jj1Xr6Mbd93O0QbV1gwlNyopj2g
	EqikCF5F6U8T7HGJ2GOYc+Rjd+Up5TeFmmwiEn/clBI2F6ELOLoGD5zwhbzQVpuKkUPlBNQ==
X-Gm-Gg: AZFdTZemM24MVHyyn/WpmM0DC47C0XZJjvM9lc3FXXd7nPfK83bJdeOoK1aTURECLqf
	/vqByB0cbP4TRczTds/Dgt1xiZe0r0xQEwJh8LUER3xdY94NbfXgkFOf8RsiVVac4oe/vVxC6KF
	7vQKSrmi6EJO0+J/iNxWpbdDGppROY3jr5rtf4nBvcxd1Rr/R5uNLkotr6gqgXM+P0bYRb5fzqd
	3rcLpVRF29N2pxhgdNdaUAZM+Lx+0kvg0N5Geo+P+44mN1DJNRNo9J0XqKyWzh+js3Ru2991Vt9
	xdnmAOifu6jDs/+t+i5uP6oaogS2ldmMGnzUtWPqFEkODokQnRTCjBi++raprl8l/rjpgfiLxmM
	u8MXAcno1cJakt0IDPeRyxV30Ay6E5fPkdvBkThjOWRa86yeKuKseuPhSfdTjufJ8esPZh/iRFO
	cMCRTCC1mm1szRpJOFc9f3Y1e3yDNa9l+g0Dl6Ur3LHgq8OsZNyg+SHCc=
X-Received: by 2002:a05:6a21:3289:b0:41c:4c3e:1132 with SMTP id adf61e73a8af0-430dd31f06amr21814360637.11.1798622296810;
        Wed, 30 Dec 2026 01:18:16 -0800 (PST)
X-Received: by 2002:a05:6a21:3289:b0:41c:4c3e:1132 with SMTP id adf61e73a8af0-430dd31f06amr21814339637.11.1798622296247;
        Wed, 30 Dec 2026 01:18:16 -0800 (PST)
Received: from ?IPV6:2401:4900:1cc5:c01a:49d5:9548:e34f:8f57? ([2401:4900:1cc5:c01a:49d5:9548:e34f:8f57])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce478d45112sm7228727a12.22.2026.12.30.01.18.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 01:18:15 -0800 (PST)
Message-ID: <5239eb76-1e48-4a11-bc6e-2e61c56c8de9@redhat.com>
Date: Wed, 30 Dec 2026 14:48:05 +0530
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 3/8] liveupdate: add sysfs counters for incoming
 sessions and files
To: Chris Down <chris@chrisdown.name>, Pasha Tatashin <tatashin@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
 Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 "H. Peter Anvin" <hpa@zytor.com>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, x86@kernel.org,
 liveupdate@lists.linux.dev, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
 kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
 sashiko-bot@kernel.org
References: <cover.1798561164.git.chris@chrisdown.name>
 <e6eb27a522ac3f88be1fb7818be7051acd961cb8.1798561164.git.chris@chrisdown.name>
Content-Language: en-US
From: Mukesh Pilaniya <mpilaniy@redhat.com>
In-Reply-To: <e6eb27a522ac3f88be1fb7818be7051acd961cb8.1798561164.git.chris@chrisdown.name>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 29/12/26 9:50 pm, Chris Down wrote:
> Our rollout also needs to stop if a file can't be retrieved, and we want
> to track files that userspace never asks for.
> 
> Today the process that tries a retrieve sees its error, but a fleet
> collector can't see that error or tell whether a session went
> unclaimed.
> 
> Add counters for the incoming sessions and files to
> /sys/kernel/liveupdate/incoming/, with a directory each for sessions and
> files, so either can grow more attributes later:
> 
>     sessions/count
>     files/count
>     files/retrieved
>     files/failed
>     files/dropped
> 
> A collector can stop the rollout on files/failed > 0, and track files
> that were dropped or are still held. The session owner already knows
> which VM or service it belongs to, so there is no need to expose session
> names.
> 
> sessions/count and files/count come from the metadata the previous
> kernel handed over. They are counted once at boot, so a collector can
> see what was handed over even if nothing ever opens /dev/liveupdate.
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>
Reviewed-by: Mukesh Pilaniya <mpilaniy@redhat.com>

> ---
>  .../ABI/testing/sysfs-kernel-liveupdate       | 25 +++++++-
>  Documentation/userspace-api/liveupdate.rst    |  7 +++
>  kernel/liveupdate/luo_file.c                  | 17 +++++-
>  kernel/liveupdate/luo_internal.h              | 19 +++++-
>  kernel/liveupdate/luo_session.c               |  8 +++
>  kernel/liveupdate/luo_sysfs.c                 | 58 +++++++++++++++++++
>  6 files changed, 130 insertions(+), 4 deletions(-)
> 
> diff --git a/Documentation/ABI/testing/sysfs-kernel-liveupdate b/Documentation/ABI/testing/sysfs-kernel-liveupdate
> index 1e01b9daebb0..63ad884ab34f 100644
> --- a/Documentation/ABI/testing/sysfs-kernel-liveupdate
> +++ b/Documentation/ABI/testing/sysfs-kernel-liveupdate
> @@ -2,7 +2,7 @@ What:		/sys/kernel/liveupdate/incoming/
>  Date:		Dec 2026
>  Contact:	liveupdate@lists.linux.dev
>  Description:
> -		Incoming Live Update Orchestrator (LUO) state.
> +		Incoming Live Update Orchestrator (LUO) state and counters.
>  		Present when live update is enabled. Each attribute is read
>  		independently.
>  Users:		system monitoring
> @@ -20,3 +20,26 @@ Description:	read only
>  		- "failed": Deserialization failed. Opening /dev/liveupdate
>  		  returns -EIO.
>  Users:		system monitoring
> +
> +What:		/sys/kernel/liveupdate/incoming/sessions/count
> +What:		/sys/kernel/liveupdate/incoming/files/count
> +Date:		Dec 2026
> +Contact:	liveupdate@lists.linux.dev
> +Description:	read only
> +		Number of sessions and number of files handed over by the
> +		previous kernel, respectively, as recorded in the incoming
> +		session metadata.
> +Users:		system monitoring
> +
> +What:		/sys/kernel/liveupdate/incoming/files/retrieved
> +What:		/sys/kernel/liveupdate/incoming/files/failed
> +What:		/sys/kernel/liveupdate/incoming/files/dropped
> +Date:		Dec 2026
> +Contact:	liveupdate@lists.linux.dev
> +Description:	read only
> +		Number of successful retrieves, permanent retrieve failures,
> +		and files discarded at session finish without a recorded
> +		retrieve outcome, respectively. Each file is counted at most
> +		once, when its retrieve outcome is recorded or at session
> +		finish. Lookups of unknown tokens are not counted.
> +Users:		system monitoring
> diff --git a/Documentation/userspace-api/liveupdate.rst b/Documentation/userspace-api/liveupdate.rst
> index cdd74627ab75..d9d7b5f9a39b 100644
> --- a/Documentation/userspace-api/liveupdate.rst
> +++ b/Documentation/userspace-api/liveupdate.rst
> @@ -45,6 +45,13 @@ For details, see:
>  - `sd_pid_notify_with_fds(3)
>    <https://www.freedesktop.org/software/systemd/man/latest/sd_pid_notify_with_fds.html>`_
>  
> +Monitoring
> +==========
> +
> +``/sys/kernel/liveupdate/incoming`` allows monitoring of incoming session
> +and file retrievals without opening ``/dev/liveupdate``.
> +See Documentation/ABI/testing/sysfs-kernel-liveupdate for the sysfs ABI.
> +
>  See Also
>  ========
>  
> diff --git a/kernel/liveupdate/luo_file.c b/kernel/liveupdate/luo_file.c
> index 9bda37b0dc4f..5580b9295f88 100644
> --- a/kernel/liveupdate/luo_file.c
> +++ b/kernel/liveupdate/luo_file.c
> @@ -110,6 +110,7 @@
>  
>  #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
>  
> +#include <linux/atomic.h>
>  #include <linux/cleanup.h>
>  #include <linux/compiler.h>
>  #include <linux/err.h>
> @@ -545,6 +546,16 @@ void luo_file_unfreeze(struct luo_file_set *file_set,
>  	memset(file_set_ser, 0, sizeof(*file_set_ser));
>  }
>  
> +/* Record the first retrieve result. A negative status is permanent. */
> +static void luo_file_set_retrieve_status(struct luo_file *luo_file, int status)
> +{
> +	luo_file->retrieve_status = status;
> +	if (status > 0)
> +		atomic_long_inc(&luo_incoming.files.retrieved);
> +	else
> +		atomic_long_inc(&luo_incoming.files.failed);
> +}
> +
>  /**
>   * luo_retrieve_file - Restores a preserved file from a file_set by its token.
>   * @file_set: The file_set from which to retrieve the file.
> @@ -613,7 +624,7 @@ int luo_retrieve_file(struct luo_file_set *file_set, u64 token,
>  	err = luo_file->fh->ops->retrieve(&args);
>  	if (err) {
>  		/* Keep the error code for later use. */
> -		luo_file->retrieve_status = err;
> +		luo_file_set_retrieve_status(luo_file, err);
>  		return err;
>  	}
>  
> @@ -627,7 +638,7 @@ int luo_retrieve_file(struct luo_file_set *file_set, u64 token,
>  			  luo_file->file, GFP_KERNEL));
>  
>  	*filep = luo_file->file;
> -	luo_file->retrieve_status = 1;
> +	luo_file_set_retrieve_status(luo_file, 1);
>  
>  	return 0;
>  }
> @@ -724,6 +735,8 @@ int luo_file_finish(struct luo_file_set *file_set)
>  					   struct luo_file, list);
>  
>  		luo_file_finish_one(file_set, luo_file);
> +		if (!luo_file->retrieve_status)
> +			atomic_long_inc(&luo_incoming.files.dropped);
>  
>  		if (luo_file->file) {
>  			xa_erase(&luo_preserved_files,
> diff --git a/kernel/liveupdate/luo_internal.h b/kernel/liveupdate/luo_internal.h
> index 7022854febda..d25ea4be76b9 100644
> --- a/kernel/liveupdate/luo_internal.h
> +++ b/kernel/liveupdate/luo_internal.h
> @@ -8,6 +8,7 @@
>  #ifndef _LINUX_LUO_INTERNAL_H
>  #define _LINUX_LUO_INTERNAL_H
>  
> +#include <linux/atomic.h>
>  #include <linux/liveupdate.h>
>  #include <linux/uaccess.h>
>  #include <linux/kho/block.h>
> @@ -92,11 +93,27 @@ enum luo_incoming_state {
>  };
>  
>  /**
> - * struct luo_incoming - Incoming session state
> + * struct luo_incoming - Incoming session state and counters
>   * @state: Deserialization state.
> + * @sessions: Session counters.
> + * @sessions.count: Sessions handed over by the previous kernel.
> + * @files: File counters.
> + * @files.count: Files in those sessions.
> + * @files.retrieved: Files retrieved.
> + * @files.failed: Permanent retrieve failures.
> + * @files.dropped: Files discarded without a retrieve outcome.
>   */
>  struct luo_incoming {
>  	enum luo_incoming_state state;
> +	struct {
> +		u64 count;
> +	} sessions;
> +	struct {
> +		u64 count;
> +		atomic_long_t retrieved;
> +		atomic_long_t failed;
> +		atomic_long_t dropped;
> +	} files;
>  };
>  
>  extern struct luo_incoming luo_incoming;
> diff --git a/kernel/liveupdate/luo_session.c b/kernel/liveupdate/luo_session.c
> index d4e895cdbae9..fb4fcde1d951 100644
> --- a/kernel/liveupdate/luo_session.c
> +++ b/kernel/liveupdate/luo_session.c
> @@ -537,6 +537,8 @@ void __init luo_session_setup_outgoing(u64 *sessions_pa)
>  int __init luo_session_setup_incoming(u64 sessions_pa)
>  {
>  	struct luo_session_header *sh = &luo_session_global.incoming;
> +	struct luo_session_ser *ser;
> +	struct kho_block_set_it it;
>  	int err;
>  
>  	if (!sessions_pa)
> @@ -546,6 +548,12 @@ int __init luo_session_setup_incoming(u64 sessions_pa)
>  	if (err)
>  		return err;
>  
> +	kho_block_set_it_init(&it, &sh->block_set);
> +	while ((ser = kho_block_set_it_read_entry(&it))) {
> +		luo_incoming.sessions.count++;
> +		luo_incoming.files.count += ser->file_set_ser.count;
> +	}
> +
>  	sh->active = true;
>  	luo_incoming.state = LUO_INCOMING_PENDING;
>  	return 0;
> diff --git a/kernel/liveupdate/luo_sysfs.c b/kernel/liveupdate/luo_sysfs.c
> index 87b423ac8c2b..ab3f0f84b49a 100644
> --- a/kernel/liveupdate/luo_sysfs.c
> +++ b/kernel/liveupdate/luo_sysfs.c
> @@ -1,5 +1,6 @@
>  // SPDX-License-Identifier: GPL-2.0-only
>  
> +#include <linux/atomic.h>
>  #include <linux/errno.h>
>  #include <linux/init.h>
>  #include <linux/kobject.h>
> @@ -31,8 +32,65 @@ static const struct attribute_group incoming_group = {
>  	.attrs	= incoming_attrs,
>  };
>  
> +static ssize_t sessions_count_show(struct kobject *kobj,
> +				   struct kobj_attribute *attr, char *buf)
> +{
> +	return sysfs_emit(buf, "%llu\n", luo_incoming.sessions.count);
> +}
> +static struct kobj_attribute sessions_count_attr =
> +	__ATTR(count, 0444, sessions_count_show, NULL);
> +
> +static struct attribute *incoming_sessions_attrs[] = {
> +	&sessions_count_attr.attr,
> +	NULL
> +};
> +
> +static const struct attribute_group incoming_sessions_group = {
> +	.name	= "sessions",
> +	.attrs	= incoming_sessions_attrs,
> +};
> +
> +static ssize_t files_count_show(struct kobject *kobj,
> +				struct kobj_attribute *attr, char *buf)
> +{
> +	return sysfs_emit(buf, "%llu\n", luo_incoming.files.count);
> +}
> +static struct kobj_attribute files_count_attr =
> +	__ATTR(count, 0444, files_count_show, NULL);
> +
> +#define LUO_INCOMING_FILES_COUNTER(_name)				\
> +static ssize_t files_##_name##_show(struct kobject *kobj,		\
> +				    struct kobj_attribute *attr,	\
> +				    char *buf)				\
> +{									\
> +	long val = atomic_long_read(&luo_incoming.files._name);		\
> +									\
> +	return sysfs_emit(buf, "%ld\n", val);				\
> +}									\
> +static struct kobj_attribute files_##_name##_attr =			\
> +	__ATTR(_name, 0444, files_##_name##_show, NULL)
> +
> +LUO_INCOMING_FILES_COUNTER(retrieved);
> +LUO_INCOMING_FILES_COUNTER(failed);
> +LUO_INCOMING_FILES_COUNTER(dropped);
> +
> +static struct attribute *incoming_files_attrs[] = {
> +	&files_count_attr.attr,
> +	&files_retrieved_attr.attr,
> +	&files_failed_attr.attr,
> +	&files_dropped_attr.attr,
> +	NULL
> +};
> +
> +static const struct attribute_group incoming_files_group = {
> +	.name	= "files",
> +	.attrs	= incoming_files_attrs,
> +};
> +
>  static const struct attribute_group *incoming_groups[] = {
>  	&incoming_group,
> +	&incoming_sessions_group,
> +	&incoming_files_group,
>  	NULL
>  };
>  

-- 
Regards,
Mukesh Pilaniya

