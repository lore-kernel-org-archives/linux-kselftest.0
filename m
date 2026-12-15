Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797317385;
	b=G38zpcleSGrSoT3vaiF+vhuEffNNRpGs54aII9eFf5o0KF6ZsuqQfY/PbqgOpioYwF2y
	 C0Ss6hHuehdDEKvCsC82yoEPr0BTPsQ8W8T0RgvpHWzNiZzCUmeuTmNxeNhaEMLL9PfcI
	 MI3D3U/aacqHiYC1ansz5ZmdUSljMAqFftS9KDZeXSGlv7L8lSPwRvrg4A/szMqxZqZJv
	 lcjOt8QoABKgGbx6HkLBFNKAoZLEEYQM+XnHjspOoeyo75i9G+QHJsNcVqu6hphiN+Gmj
	 eFWmiOz8xsLfcUqPyEbCrR9eRK+mg3wSpBLEBKyBLBK0jGsme2JDk+yVJmAiroOVlsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797317385;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=aPFg1wJEOFU/RQJRKpG+LCDpBHu0XD7hqzXmwacf8CY=;
	b=qLvEBv4CqDlXBSystHRGzEAvh7J/66Co+Z3PFw/15RxOoQPucMdvFCqc9ZIPEmgzRpim
	 eotfxPfRCebs5wKJzjTJMy/Gw1q4gemD/u3QE1MqwOSOCSPAuiHYDpGQU8+NcHk2s1CY9
	 2rP9RfCRzUwrjxtRX0QgGpbT+CZ+HI+D1g/Xym6bZ7lh5qopYVuVk/9GpRtMTFtTOhpU7
	 jSDDPVnK9WC4Un4aUElBAhJsN0/Khk26ripZb6S3L+RV3AXQ0pMD5QnKtcmICRyeyVoKO
	 YmRs+3iQZ34eTUFZMhkfkhOuyE3AdkUePUgpabSHhBcAVByYJEJ8wSk0eZshMb003Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=IhY9eDaW;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 334F2606A31D;
	Tue, 15 Dec 2026 06:49:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 334F2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=IhY9eDaW
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 7685A1477;
	Mon, 14 Dec 2026 22:49:41 -0800 (PST)
Received: from [10.164.19.84] (a081061.arm.com [10.164.19.84])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id CC0493F86F;
	Mon, 14 Dec 2026 22:49:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797317384; bh=9nFD/uLT8QMrlf+tZpUf1H0E2Dpd3bWd9db3qK2vZWE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=IhY9eDaW4KafiuLCqMpIhutu67ueYAZyXuILc3Msuvj/ubXHRD/HJdiBC+MpkZG7x
	 RgdEWfkEvv08Alt85B94Ym1aSOdOSqaQoQKw8LKXg1Nbjqx2dzsnZgKiqqClBiMewN
	 uvpiCWpXtuFnN/2U2z3d21BbrR/6+B1MlQLHlohg=
Message-ID: <033d6ab1-3dc7-4f82-911f-3fd8c38e0962@arm.com>
Date: Tue, 15 Dec 2026 12:19:37 +0530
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
Subject: Re: [PATCH RESEND v2 05/12] selftests/mm: mremap_test: skip test when
 userfaultfd is unavailable
To: ndokutovich@gmail.com
Cc: Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@suse.com>,
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
 Michal Hocko <mhocko@suse.com>, Shuah Khan <shuah@kernel.org>,
 John Hubbard <jhubbard@nvidia.com>, Kalesh Singh <kaleshsingh@google.com>,
 Anshuman Khandual <anshuman.khandual@arm.com>, Park Tae-sun
 <ts930@dgu.ac.kr>, linux-mm@kvack.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261102100211.141831-1-sarthak.sharma@arm.com>
 <20261102100211.141831-6-sarthak.sharma@arm.com>
 <db0b648f5fdd7fd798ee9fc6338b3cde.ndokutovich@gmail.com>
Content-Language: en-US
From: Sarthak Sharma <sarthak.sharma@arm.com>
In-Reply-To: <db0b648f5fdd7fd798ee9fc6338b3cde.ndokutovich@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Nikolai!

On 12/13/26 12:56 AM, ndokutovich@gmail.com wrote:
> Hi Sarthak,
> 
> I applied the 12-patch series on 4ec72f133408 (mainline, after
> v7.4-rc6) and tested mremap_test on a kernel with
> CONFIG_USERFAULTFD=n, in a 4 GiB guest:
> 
>   mainline:            not ok 26 mremap move multiple invalid vmas
>   with the series:     ok 26 # SKIP mremap move multiple invalid vmas - missing uffd
> 
> That is the only behavior change I observed.

Thanks for testing. Do you want me to add a Tested-by tag here from your
side or not, since you haven't added one?

> 
> I see 05/12 already carries David's Acked-by, so the only thing this
> adds is the before/after on a kernel without userfaultfd.
> 
> Thanks,
> Nikolai Dokutovich
