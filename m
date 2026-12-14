Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797238868;
	b=Y21X5/S05yL0sHMtmWhdcJZaU/LLxU2IgjxiXmXT9WsXcInM4wVVqrc3y3l8U1BvjOE4
	 EjcayjdpFWT4uObC/Z/MEsMHGZoMOQsq+3SWbrWG4+cGg6/0RKFcsQtOYAKbbn055QM/W
	 wT/0D9pM+IDAoq/cs+k3xssqPD3Ipf66l03JgJ5XYGmevv4R28RBITJZ6shxb4Raa2X/O
	 c5eEKabVuFv/Kg2VnvmvWAaf4feytxn1uVYhflJADK7davekrm6YOgKDQz+Lmm7MFhAXy
	 PSKRmRGf2L6DfpleCjinZ8peYX6ebmxTPhnBmKjlb69uXwLGt9RtRakujbaLsZ2Tbfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238868;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=TaTtph8uLHiTZBjGjh6sK95k/UB7GAC5nPlODsj7jIU=;
	b=PsFaub1E/HQc6ol3OG5gY8q8yVoTPuHZzg1JBRp5K4yHJdAXPTkaNSinKWYb9YXP9Lgy
	 MdBWVEc4qfEDqyCrkU3E75o/rZGYVRAkLYvPgXFsZQIB+7ZKZGPKvPOqbxUieBEWyGwnZ
	 /vbAEcHUhPQabCzvCkMgyiMl1ZPtktclKMyn+DdwW+KbcgFjDUcsH3PfyPxYkG0DXgOSx
	 H8dFhWfK63vxeeFB9F3X5FhL/lxNwVaUrx7yGt7eYFR3K4PFeu/m1lZ+ZdcBz4RvJTR9q
	 W4pAVb37Jvur3QlqO/+/OgZ1Bg1Pl0GE/oA9VcXrQ4OUHOP+ddHbS2ibpKiQDMVotrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OJsIK4OY;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=XysgLDoW;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A2BA606A331
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 09:01:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A2BA606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OJsIK4OY;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=XysgLDoW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797238867;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=TaTtph8uLHiTZBjGjh6sK95k/UB7GAC5nPlODsj7jIU=;
	b=OJsIK4OYE7FjoC/qxjRYAmV5wxavThWFsTCgzt+iNOJSZufE8rso9OLO4e6HrTICgyPIqW
	tqpLs2QU9I9JUDxpoGqvJl2Bg9R+/X0SLGIK6h44gAR2pRUomiit+TGZes7Kcjh6fwZ9I8
	PuWmfRHS9WZhR1ElJq3nT+3ei8gq25U=
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com
 [209.85.210.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-662-eRaongr7Ndi-rnwpnoHZ-A-1; Mon, 14 Dec 2026 09:01:05 +0000
X-MC-Unique: eRaongr7Ndi-rnwpnoHZ-A-1
X-Mimecast-MFC-AGG-ID: eRaongr7Ndi-rnwpnoHZ-A_1797238864
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e0d2faaa4fso1931026b3a.2
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 01:01:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797238864; x=1797843664; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TaTtph8uLHiTZBjGjh6sK95k/UB7GAC5nPlODsj7jIU=;
        b=XysgLDoWVzxbABnF3BQ2xxK6V0/0m6uKPDwTTjdbF3kt0V0TclKnB/mTUgSjWl+L6Q
         kCW3VcKD7UpZPclcIhHmQgrwt9GfSFX8VqdZLQ+8M8Z4VSqccmKYcqGpzpXEyd9X1e5S
         fFQDGOpwMbSb4OPEXJW0HLkqr8OyjJ0XlXKcGCvC3ut3jX0m8rueKOGedhR8Kq9Mqe/Y
         3u1+RQTeeu4erpQdLqSlc8seHX+ndTTG1BdFym82sjIF+cpRz0nC5NM2wv3yvNW9e0mY
         XS9DM4wLuU2OKQhPanA5bCyUpDHUp8tibcMqcGSL/Q2ouA4tf5HcVMTPUBMIyTsycChn
         7OOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797238864; x=1797843664;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TaTtph8uLHiTZBjGjh6sK95k/UB7GAC5nPlODsj7jIU=;
        b=s4rycm6KwhzhcqoqMKGETHCNbxsuEJu1Sc0RzQzD3QM1YUs4Gswnx4eiWGvbRakDmp
         n8nwsv3gEmjQOcAPG74EW7jvmHZOve+p4IvHA8i6N6Zay4L8q/XSTDA90D2WTaIBwvmE
         W4dguIVKXWLfcBjv9u2g3qzMqr1xsfnR3F7AgwfqxYXIt46O8lKGqrgrjSLveod1UTfA
         fC4NcnogxMbD9oT8SshGlS0ldSfvKpz2JfOW+s9cOLoLjoZvRvxpA81ia/p/a9BPXzEc
         2Y8TDx8tCS3kSxZ82V+jwn634krjfWhbVY9egbbVx1oVmLShnbAutcAPJnuSj19lpEK/
         uFcQ==
X-Forwarded-Encrypted: i=1; AL+hErEtPoFkgTlN2uFw6eJkUMBRJDU7i2ygCHWpIyTGkdMPXy/5E8lkIsy7i/U+CMyldCs8MEXGhcHNflhR8cPFzfo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGebE+yqMjXU961WWbnADEhkEPrycurkCX8Z/FxYipFt0HFmYR1
	JDP1UgX1fpweZWJ8c9BfTX8Uugh6tWmrUKNOt24RgKpAsGbcmCWyZJMqS5selRVhG/j/5oRqRJj
	hQWhPVwbNN+4/FDtz5vyNOYSZmdVHX8qz1jeWqVSPykSFjdetz39dDcYQVOqRP7oX9NdEiQ==
X-Gm-Gg: AZFdTZe7vpjSgDHeUQgjGDOYCFT2gr3ueksG05+CEchthaxAxSeG8Znjm2JbrzPqIf2
	4M3OulFEjt5A5AZRggy0QU1vu4N0M1FDQP18OcxvkTl4tIJAMBIt7W0SggOiBTnfYIrReD/xmTh
	NU7LJT2MiIlqFvWS00pbmNlC5lFbhkJwtTHHeQgVU4lB19A8HDqhrty0MtHfuOYvFwTxN99AH6q
	8Txlrxnkwxx3I6VYwTx3gvd01C1D2kXfhqaMMc3hxem4+gt4raBFaesP7fCF6zPCZ5/q+S9lrKg
	p0ZiJqWuKKwl52U3bBCylOrYyrkpQ08GU8b41BREaq8zSCyvXtgmrW4zTWtU7Vt05/wAAkfVTM6
	rwmUS+8Apfk51/4uHBdTfySws43WFpq03IhQsulhVzCPTT5Rtz6EfSCpBXdU1rSmmUmwm
X-Received: by 2002:a05:6a00:194b:b0:8b5:9654:d340 with SMTP id d2e1a72fcca58-8e983e3919bmr4818383b3a.33.1797238863727;
        Mon, 14 Dec 2026 01:01:03 -0800 (PST)
X-Received: by 2002:a05:6a00:194b:b0:8b5:9654:d340 with SMTP id d2e1a72fcca58-8e983e3919bmr4818343b3a.33.1797238863260;
        Mon, 14 Dec 2026 01:01:03 -0800 (PST)
Received: from [10.76.99.122] ([115.110.236.142])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea44d937bbsm3090430b3a.30.2026.12.14.01.00.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 01:01:02 -0800 (PST)
Message-ID: <22329986-0c34-4a90-889b-850e5227fbc9@redhat.com>
Date: Mon, 14 Dec 2026 14:30:57 +0530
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
Subject: Re: [PATCH 2/2] selftests/liveupdate: Test ENOTTY for foreign ioctls
 with a NULL argument
To: Chris Down <chris@chrisdown.name>, Mike Rapoport <rppt@kernel.org>,
 Pratyush Yadav <pratyush@kernel.org>, pasha.tatashin@soleen.com
Cc: Shuah Khan <shuah@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>,
 Pasha Tatashin <tatashin@kernel.org>, linux-kselftest@vger.kernel.org,
 kexec@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-api@vger.kernel.org, kernel-team@meta.com
References: <cover.1796710977.git.chris@chrisdown.name>
 <0067006dae21492b44e9862a1a4430e933bbcbb4.1796710977.git.chris@chrisdown.name>
Content-Language: en-US
From: Mukesh Pilaniya <mpilaniy@redhat.com>
In-Reply-To: <0067006dae21492b44e9862a1a4430e933bbcbb4.1796710977.git.chris@chrisdown.name>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 08/12/26 11:53 am, Chris Down wrote:
> Check that another driver's command whose number falls inside the ioctl
> table of /dev/liveupdate or of a session fd fails with ENOTTY when its
> argument is NULL, and that a known command with a NULL argument still
> fails with EFAULT.
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>
Reviewed-by: Mukesh Pilaniya <mpilaniy@redhat.com>

> ---
>  tools/testing/selftests/liveupdate/liveupdate.c | 17 ++++++++++++++++-
>  1 file changed, 16 insertions(+), 1 deletion(-)
> 
> diff --git a/tools/testing/selftests/liveupdate/liveupdate.c b/tools/testing/selftests/liveupdate/liveupdate.c
> index 3e5a29b070f5..f3d4589d3915 100644
> --- a/tools/testing/selftests/liveupdate/liveupdate.c
> +++ b/tools/testing/selftests/liveupdate/liveupdate.c
> @@ -534,12 +534,18 @@ TEST_F(liveupdate_device, preserve_many_files)
>  #define LUO_NR_BELOW_SESSION_BASE	(LIVEUPDATE_CMD_SESSION_BASE - 1)
>  #define LUO_NR_MAX			_IOC_NRMASK
>  
> +/* Hmm, it's another driver's command, but with a familiar number! */
> +#define LUO_FOREIGN_CMD(nr)		_IO('T', (nr))
> +
>  /*
>   * Test Case: Unknown IOCTL Numbers
>   *
>   * Verifies that command numbers outside the ioctl tables of /dev/liveupdate
>   * and of a session fd fail with ENOTTY, not EINVAL, which is reserved for a
> - * known command with a bad argument.
> + * known command with a bad argument. Also verifies that a command whose
> + * number is in the table, but whose type is not LUO's, fails with ENOTTY
> + * even when its argument cannot be read, while a known command with the
> + * same argument still fails with EFAULT.
>   */
>  TEST_F(liveupdate_device, unknown_ioctl_number)
>  {
> @@ -567,6 +573,15 @@ TEST_F(liveupdate_device, unknown_ioctl_number)
>  			buf), 0);
>  	EXPECT_EQ(errno, ENOTTY);
>  
> +	EXPECT_LT(ioctl(self->fd1,
> +			LUO_FOREIGN_CMD(LIVEUPDATE_CMD_CREATE_SESSION), NULL), 0);
> +	EXPECT_EQ(errno, ENOTTY);
> +	EXPECT_LT(ioctl(session_fd,
> +			LUO_FOREIGN_CMD(LIVEUPDATE_CMD_SESSION_PRESERVE_FD), NULL), 0);
> +	EXPECT_EQ(errno, ENOTTY);
> +	EXPECT_LT(ioctl(session_fd, LIVEUPDATE_SESSION_GET_NAME, NULL), 0);
> +	EXPECT_EQ(errno, EFAULT);
> +
>  	ASSERT_EQ(close(session_fd), 0);
>  }
>  

-- 
Regards,
Mukesh Pilaniya

