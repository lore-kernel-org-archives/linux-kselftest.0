Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622758;
	b=IpiG9Le9eEKNvWbVe2MG066h/jR+PVu+XfPKiTwn00zyHVd6nbgkODV4nBoBXNCl0/W2
	 AfbuiXHbTh6Uwm2+LnZDsACTKOto1xmaX2Ha/Om49ei+cKvketmP3z7Fm/C4uzwH8KXdL
	 5mVAvioCZnnjsqjP0GRW0+BEwSsaIlTHW/wAxEr+uBmx8uonKPOuL3YJfBCkqyyLDgV0S
	 /fqaX2gvKA/YS1dTOTJ3BslyTjYPnylca/NIyQBPilwm9P+0a1TTF8C2kriEJw4syWKHk
	 nd0pkPc9Rv56lPE/pjbw5TqbHGuclUlCf8nSO7n+E4vHYgU3Jy1VjlzcQdYFAj/WDIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622758;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=GiT6HHf1+2keULIptM2Ik/BaBfTTZZ+5/ewQiyeSOfk=;
	b=4m5TsQjxyzeJKNbstzJ+WlS+nPu/OcQDqfdYlAwwECgFuIQbxvjj0+UqXrTDu6V7aG3k
	 Kg5gu4U+79u6nII1BJWQaXVPym8P0tRug35QlIs7QFc43S3QL8QGaEIY41fJMOlld58S6
	 ksH6KtZIBpMY80fyWZ6MlkIU3N7NETMuBlOkNRsIkZbAgwVGNxgJa00c5KR3OKvQTBb/E
	 3JPoPUnVGg4V8VexkJsTctfS1ef9TLNEYGpGViPnJE7TBhrWq/kCbtmYeMAGVFblQmdGR
	 2KSmcQl0EWRk7k7Ff1bQ1qzvH9xYX3ktcq4JPcUB3wMEVYFhHtONjct4cifZJBxZbxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QFerR1Yp;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=daP1LuIs;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E76A3606A688
	for <linux-kselftest@vger.kernel.org>; Wed, 30 Dec 2026 09:25:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E76A3606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QFerR1Yp;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=daP1LuIs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798622756;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GiT6HHf1+2keULIptM2Ik/BaBfTTZZ+5/ewQiyeSOfk=;
	b=QFerR1YpDKKus0cZMzSMYRMiWXYdqo4+fHa6MbTTa6md2lvstAXCoLn749zLOjEM6I8pXH
	6Sp5FtpNJh7KpWuYgJ2TuhySrH6YrZiZfMB3aESANl3a70+ndXPL0ykwae1YC6tZYggIMP
	7DWmxGRY9xPOTl2gsKIxBcpkQXIji7A=
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com
 [209.85.210.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-435-16cPeNY5Nm2WgIXcYpynQg-1; Wed, 30 Dec 2026 09:25:55 +0000
X-MC-Unique: 16cPeNY5Nm2WgIXcYpynQg-1
X-Mimecast-MFC-AGG-ID: 16cPeNY5Nm2WgIXcYpynQg_1798622754
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e2f375c5ecso5614747b3a.3
        for <linux-kselftest@vger.kernel.org>; Wed, 30 Dec 2026 01:25:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798622754; x=1799227554; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GiT6HHf1+2keULIptM2Ik/BaBfTTZZ+5/ewQiyeSOfk=;
        b=daP1LuIs5O+Lw3BZCWUTspMt2a2nUX0A3BD/2kYlxWETkj/5NOTAUAyiBtmZ6uqtVC
         Mox1xxtqyw1sicmn3Wjn9EvKSUBIL1vRpd+eGx3WERxsQ5IKTjP/uilFQao2VwO/17Bl
         /iWFt7CP/X0tv8+UM3sZlcIbYr0pjih3oSu6KaVb6cdFG7yJFbrlX7wbqoFIXyhuD1r6
         SsysDDUuR80RKih3aIGeA4mPmvrSDYtx/sBdwjsvUtCzyHj4aPRw2swb5ShxXVFisK6W
         DRRrGbgMe0L0Kxqp+jLpAz8ihvyDxEcJDIBJrpHFNJGd3YWnO5kg2UgYke5JNXkvOtuJ
         /LYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622754; x=1799227554;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GiT6HHf1+2keULIptM2Ik/BaBfTTZZ+5/ewQiyeSOfk=;
        b=j/41m7E+EK2yu0NpWmo2NcrUYFBFfkbZCPhIJHwHBS5quIelGeembkOku0idr4dGZm
         dVymQAubFTaVaKh7SCb3cDLguDcSMFHJDSWFBaJBEMhefaMGLZYzest2H6tf2yIqk5Eb
         T8TUNmQYLG8aBEb/E8/kRid/sK8DnMqzE63UdrNPmJbiTshnOmoQoralCFeYAHrKYbMl
         8a5Z5VQYfa28yr5b57cI9+fJxrI5/7M4kljndbhzljIfgAz6p1x2zFWXzUbwoX/+o3Yv
         HzKfxVsyn9bGymJmGIMdgjNUItDzi1i4/357avilTIC4ILKTik/GFXkvqE2/j9R3yXoO
         Bb+w==
X-Forwarded-Encrypted: i=1; AL+hErGk1zKqCSRvM6i3EeQdBuR0JmOQ9QrUDmG0HXfF5FkvFaXVTYqth00YYz8DNKvlUEx31TxZW7zVhNB2g29HpTQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEidsXzE8pSiW+41gSTOY2VXDkghEd+DdbdOWMsbDRufji9GQ1w
	xA82pMJYmpryFjpexyZsOtLOlEA+IupQpIknI71l9sGm2ULyIl7kegUywL36lgXB8wuroyBth+p
	cyyQgXVEbztVQiv7J1gCG7QLCkprAvp1wlWyxrfMzl8ssQNAf88Ox+MR1d/WStWDuV6XSig==
X-Gm-Gg: AZFdTZfJUEXz2MK+gekid2HwJI1SJcjFocmIGVc/cMLYyq2ynFybsKdPDz4iXAHvAwV
	+lWCP1e3Ccydf0Rdqkua1v/Y8GjbBXpCkz2UvttImpAG5EapYChnY9dww9c/aOn082tqNRBYQ+L
	/TGcxmU+3VGsvaJWzkjVX0VuIrpFhElr9A91zmCjTYSQ0chh93qYuR6tkh/Pm89BK48/UB4nRjq
	FYO7o/v4p0HCPErX9xSrTD+lPj1qoqO0spfMyMXVQKYyPs4bPvisdl33/8N74U9QLzxq/PkheXa
	QmBieRy4SkuzKEPeDJHZmhk9OSDTjR6+AQ7d5Il0CoJlmXgqboF/4olxjOzEAWKh3YyIP7Oennl
	5pwUaGRwrr6Uxu/y7p2VevOkjnCFReWuxHBPFq+Y5A2uBLZHzlEiwn5hIZ+f4ZJ+DMzID4q5i6i
	zVXVtzQfS7o85HvE8jNwB5P9NrHtixMWNqaP+BQhcjowcsLUip7JFKbgk=
X-Received: by 2002:a05:6a00:801a:b0:8f2:406f:9a91 with SMTP id d2e1a72fcca58-8f274d87c41mr19572913b3a.33.1798622754275;
        Wed, 30 Dec 2026 01:25:54 -0800 (PST)
X-Received: by 2002:a05:6a00:801a:b0:8f2:406f:9a91 with SMTP id d2e1a72fcca58-8f274d87c41mr19572887b3a.33.1798622753770;
        Wed, 30 Dec 2026 01:25:53 -0800 (PST)
Received: from ?IPV6:2401:4900:1cc5:c01a:49d5:9548:e34f:8f57? ([2401:4900:1cc5:c01a:49d5:9548:e34f:8f57])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628fd41sm23818708b3a.50.2026.12.30.01.25.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 01:25:53 -0800 (PST)
Message-ID: <f4d1b9f8-cbb5-42d4-9444-4fb8f51de998@redhat.com>
Date: Wed, 30 Dec 2026 14:55:43 +0530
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
Subject: Re: [PATCH v4 8/8] selftests/liveupdate: check handover revival,
 sequence and memory stats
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
 <7cbfd56fd2dc29b37778acb3338fc5a4cb944e1e.1798561164.git.chris@chrisdown.name>
Content-Language: en-US
From: Mukesh Pilaniya <mpilaniy@redhat.com>
In-Reply-To: <7cbfd56fd2dc29b37778acb3338fc5a4cb944e1e.1798561164.git.chris@chrisdown.name>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 29/12/26 9:50 pm, Chris Down wrote:
> Extend the handover stats test to cover the new files. On the first
> boot, kho/incoming/state should be none, liveupdate_num 0, and both KHO
> sizes 0. After the kexec, the handover should be revived and
> liveupdate_num should be 1.
> 
> restored_size should grow by at least a page each time a memfd is
> retrieved or dropped. The memfd in the unclaimed session is retrieved
> last, once everything else is done.
> 
> Reviewed-by: Pasha Tatashin <tatashin@kernel.org>
> Signed-off-by: Chris Down <chris@chrisdown.name>
Reviewed-by: Mukesh Pilaniya <mpilaniy@redhat.com>

> ---
>  .../selftests/liveupdate/luo_handover_stats.c | 78 ++++++++++++++++---
>  1 file changed, 69 insertions(+), 9 deletions(-)
> 
> diff --git a/tools/testing/selftests/liveupdate/luo_handover_stats.c b/tools/testing/selftests/liveupdate/luo_handover_stats.c
> index 4c23ad0c140d..8e6ca20448b8 100644
> --- a/tools/testing/selftests/liveupdate/luo_handover_stats.c
> +++ b/tools/testing/selftests/liveupdate/luo_handover_stats.c
> @@ -10,6 +10,7 @@
>  #include <libliveupdate.h>
>  
>  #define LUO_DIR "/sys/kernel/liveupdate/"
> +#define KHO_INCOMING_DIR "/sys/kernel/kho/incoming/"
>  
>  #define SESSION_CLAIMED "stats-claimed"
>  #define SESSION_UNCLAIMED "stats-unclaimed"
> @@ -34,13 +35,13 @@ static struct {
>  	unsigned long long files;
>  } before_open;
>  
> -static void read_luo(const char *name, char *buf, size_t len)
> +static void read_sysfs(const char *dir, const char *name, char *buf, size_t len)
>  {
>  	char path[128];
>  	ssize_t n;
>  	int fd;
>  
> -	snprintf(path, sizeof(path), LUO_DIR "%s", name);
> +	snprintf(path, sizeof(path), "%s%s", dir, name);
>  	fd = open(path, O_RDONLY);
>  	if (fd < 0)
>  		fail_exit("open %s", path);
> @@ -60,6 +61,11 @@ static void read_luo(const char *name, char *buf, size_t len)
>  		buf[n - 1] = '\0';
>  }
>  
> +static void read_luo(const char *name, char *buf, size_t len)
> +{
> +	read_sysfs(LUO_DIR, name, buf, len);
> +}
> +
>  static void expect_state(const char *state, const char *expected)
>  {
>  	if (strcmp(state, expected))
> @@ -67,13 +73,13 @@ static void expect_state(const char *state, const char *expected)
>  				   expected);
>  }
>  
> -static unsigned long long read_number(const char *name)
> +static unsigned long long read_number(const char *dir, const char *name)
>  {
>  	unsigned long long val = 0;
>  	char buf[32];
>  	char *p;
>  
> -	read_luo(name, buf, sizeof(buf));
> +	read_sysfs(dir, name, buf, sizeof(buf));
>  	for (p = buf; *p >= '0' && *p <= '9'; p++) {
>  		if (val > (ULLONG_MAX - (*p - '0')) / 10)
>  			break;
> @@ -81,19 +87,45 @@ static unsigned long long read_number(const char *name)
>  	}
>  	if (p == buf || *p)
>  		ksft_exit_fail_msg("%s%s reads '%s', not a 64-bit unsigned number\n",
> -				   LUO_DIR, name, buf);
> +				   dir, name, buf);
>  	return val;
>  }
>  
>  static void expect_count(const char *name, unsigned long long expected)
>  {
> -	unsigned long long val = read_number(name);
> +	unsigned long long val = read_number(LUO_DIR, name);
>  
>  	if (val != expected)
>  		ksft_exit_fail_msg("%s is %llu, expected %llu\n", name, val,
>  				   expected);
>  }
>  
> +static void expect_kho_state(const char *expected)
> +{
> +	char state[16];
> +
> +	read_sysfs(KHO_INCOMING_DIR, "state", state, sizeof(state));
> +	if (strcmp(state, expected))
> +		ksft_exit_fail_msg("kho/incoming/state is '%s', expected '%s'\n",
> +				   state, expected);
> +}
> +
> +static unsigned long long kho_size(const char *name)
> +{
> +	return read_number(KHO_INCOMING_DIR, name);
> +}
> +
> +static unsigned long long expect_more_restored(unsigned long long prev)
> +{
> +	unsigned long long restored = kho_size("restored_size");
> +
> +	if (restored < prev + getpagesize() ||
> +	    restored > kho_size("preserved_size"))
> +		ksft_exit_fail_msg("restored_size went from %llu to %llu\n",
> +				   prev, restored);
> +	return restored;
> +}
> +
>  static void expect_counts(unsigned long long retrieved,
>  			  unsigned long long dropped)
>  {
> @@ -118,8 +150,8 @@ static void read_before_open(void)
>  	}
>  
>  	read_luo("incoming/state", before_open.state, sizeof(before_open.state));
> -	before_open.sessions = read_number("incoming/sessions/count");
> -	before_open.files = read_number("incoming/files/count");
> +	before_open.sessions = read_number(LUO_DIR, "incoming/sessions/count");
> +	before_open.files = read_number(LUO_DIR, "incoming/files/count");
>  }
>  
>  static void expect_before_open(const char *state, unsigned long long sessions,
> @@ -145,6 +177,10 @@ static void run_stage_1(int luo_fd)
>  
>  	ksft_print_msg("[STAGE 1] Checking state on a cold boot...\n");
>  	expect_before_open("none", 0, 0);
> +	expect_count("incoming/liveupdate_num", 0);
> +	expect_kho_state("none");
> +	if (kho_size("preserved_size") || kho_size("restored_size"))
> +		ksft_exit_fail_msg("KHO sizes aren't 0 on a cold boot\n");
>  
>  	create_state_file(luo_fd, STATE_SESSION_NAME, STATE_MEMFD_TOKEN, 2);
>  
> @@ -178,11 +214,16 @@ static void run_stage_1(int luo_fd)
>  
>  static void run_stage_2(int luo_fd, int state_session_fd)
>  {
> -	int claimed_fd, err, mfd, stage;
> +	int claimed_fd, unclaimed_fd, err, mfd, stage;
> +	unsigned long long restored;
>  
>  	ksft_print_msg("[STAGE 2] Checking state before and after the first open...\n");
>  	expect_before_open("pending", 3, 4);
>  	expect_counts(0, 0);
> +	expect_count("incoming/liveupdate_num", 1);
> +	expect_kho_state("revived");
> +	if (!kho_size("preserved_size"))
> +		ksft_exit_fail_msg("kho/incoming/preserved_size is 0\n");
>  
>  	restore_and_read_stage(state_session_fd, STATE_MEMFD_TOKEN, &stage);
>  	if (stage != 2)
> @@ -197,6 +238,7 @@ static void run_stage_2(int luo_fd, int state_session_fd)
>  	if (claimed_fd < 0)
>  		fail_exit("luo_retrieve_session for '%s'", SESSION_CLAIMED);
>  
> +	restored = kho_size("restored_size");
>  	mfd = restore_and_verify_memfd(claimed_fd, MFD_RETRIEVED_TOKEN,
>  				       MFD_RETRIEVED_DATA);
>  	if (mfd < 0)
> @@ -204,6 +246,7 @@ static void run_stage_2(int luo_fd, int state_session_fd)
>  			  MFD_RETRIEVED_TOKEN);
>  	close(mfd);
>  	expect_counts(2, 0);
> +	restored = expect_more_restored(restored);
>  
>  	mfd = restore_and_verify_memfd(claimed_fd, MFD_RETRIEVED_TOKEN,
>  				       MFD_RETRIEVED_DATA);
> @@ -225,6 +268,7 @@ static void run_stage_2(int luo_fd, int state_session_fd)
>  	close(claimed_fd);
>  
>  	expect_counts(2, 1);
> +	expect_more_restored(restored);
>  
>  	ksft_print_msg("[STAGE 2] Finishing the state session...\n");
>  	if (luo_session_finish(state_session_fd) < 0)
> @@ -233,6 +277,22 @@ static void run_stage_2(int luo_fd, int state_session_fd)
>  
>  	/* Finishing the state session must not drop anything. */
>  	expect_counts(2, 1);
> +	restored = kho_size("restored_size");
> +
> +	ksft_print_msg("[STAGE 2] Retrieving the memfd in '%s'...\n",
> +		       SESSION_UNCLAIMED);
> +	unclaimed_fd = luo_retrieve_session(luo_fd, SESSION_UNCLAIMED);
> +	if (unclaimed_fd < 0)
> +		fail_exit("luo_retrieve_session for '%s'", SESSION_UNCLAIMED);
> +	mfd = restore_and_verify_memfd(unclaimed_fd, MFD_UNCLAIMED_TOKEN,
> +				       MFD_UNCLAIMED_DATA);
> +	if (mfd < 0)
> +		fail_exit("restore_and_verify_memfd for token %#x",
> +			  MFD_UNCLAIMED_TOKEN);
> +	close(mfd);
> +	close(unclaimed_fd);
> +	expect_counts(3, 1);
> +	expect_more_restored(restored);
>  
>  	ksft_print_msg("\n--- HANDOVER STATS TEST PASSED ---\n");
>  }

-- 
Regards,
Mukesh Pilaniya

