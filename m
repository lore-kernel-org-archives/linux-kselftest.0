Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797852158;
	b=LtpMebQ2w8j1ydAoEtJHVYH+K0UJcap1ptKMSql1r9L6WW+YO/dN+F6W7kiXX8kEcGH6
	 t+un73UsWhaZxBYya00WmUCpMZ5UhfrcCDyijt0aSuyzuA6pI4y0VfGEMAnA1xkm9O3Xg
	 2KfhIje4P7QtIr+yQcjLgg33f5mZLxkIVGm7JpZZ0dOSshDonfbzzTBOWuc3bp4UhfyTD
	 xqyz02FO50NJ4WTLuCsvC6KRDKj1A8OfH1TKrHag3ZrQ270FMYmjEecdpfCoT4acb43mv
	 sVOjp/U9Q1nbucVWxYpCjutB7jvBsK5mId2b57BBjPr+lCJ2U+rhRlOJxZKzJdzwRnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797852158;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Kq2gykbi0/Xlb3n8kqQbXv79Bqc4i71R+KSYVkG8ne8=;
	b=w+39HG7ztA0iT+7xU6bnkdGMxgpxE8LHtNrkKaeQBEMUIH+e26sZCqmYxOXY1c/hhd+m
	 AVdIyvD92VWK7NVQcesHJIQmT0VQi4XUyjopK1OT4rfKTwpQeMlRM9C5/DupgyZRJpitc
	 i6yWG8TJyDL4YQArDKC6avFd3wKeCiN/dkgPNUeHd5PoUbUjhyklqg1uhEUJcRxUfRZoY
	 nLGzwmfS4w1HNe4JqRM5DeG0rrqVuiJor53eyZ6enNzWLfKy6SwMZNEP71F7KwLbdWBQk
	 bemSNcXT185HnX2Jj6Jico+QJxLo5L8tzWT0QnXfc4vPvxEpw6pUnw8eIfNm3s/A+RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=avZ7SrsO;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 663AC606A334;
	Mon, 21 Dec 2026 11:22:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 663AC606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=avZ7SrsO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797852158; x=1829388158;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=Kq2gykbi0/Xlb3n8kqQbXv79Bqc4i71R+KSYVkG8ne8=;
  b=avZ7SrsOu4ZY497SNgKoeyeq77BK7nfQYE8nr8EzUj10HRReYYkhDWa+
   DnZohhZv8oSuxAyvfuVWOVy/mCoh/pTaZ31P6O1yOAeQLrjMrf43pAgEo
   Y7tBrkJCFpvXAPwnxG9qRswzvwhyUX9tP0NDvsQTR4wisO4BrD0oxo2JD
   3ctTABwhFlXLX6VbXB6OuhExFESyOGtD89wLSmpCwLhdTXcHrqiVCjXdi
   CkvpDxtkvYtbhSZz1n3/x/0Zjlfik+i3e8XNgNPVT1+4Xb1bu2Mbfbe6A
   HmLNYVHczgh8Ni9tZmNw6Us/lEsqRHigVQeFvjngTc4jYUuiQvjxJGg2o
   Q==;
X-CSE-ConnectionGUID: NH55cUAPS0aCmgoDBksz6w==
X-CSE-MsgGUID: M2iZ2fMHQNaqjbBN4L4qkw==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6817578"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6817578"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 03:22:37 -0800
X-CSE-ConnectionGUID: nvoWnDAuQse0IU9Elnv65w==
X-CSE-MsgGUID: /mTJgE1eT/CLvbkfKqXxhw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="20361773"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 21 Dec 2026 03:22:33 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfbTH-000000000Nv-0Sl8;
	Mon, 21 Dec 2026 11:22:27 +0000
Date: Mon, 21 Dec 2026 12:21:58 +0100
From: kernel test robot <lkp@intel.com>
To: Chris Down <chris@chrisdown.name>, Pasha Tatashin <tatashin@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, Alexander Graf <graf@amazon.com>,
	Baoquan He <baoquan.he@linux.dev>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, liveupdate@lists.linux.dev,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/8] liveupdate: expose incoming session state in sysfs
Message-ID: <20261221121842.6RpCe6Ib-lkp@intel.com>
References: <5f91ff4300bb8c7edacabcd5e19ae727aef5896f.1797802756.git.chris@chrisdown.name>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <5f91ff4300bb8c7edacabcd5e19ae727aef5896f.1797802756.git.chris@chrisdown.name>

Hi Chris,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 507b1167dcd868ab7ad0fdb92051a723aa4bb44d]

url:    https://github.com/intel-lab-lkp/linux/commits/Chris-Down/kho-reclaim-the-metadata-page-left-reserved-after-kexec/20261220-134116
base:   507b1167dcd868ab7ad0fdb92051a723aa4bb44d
patch link:    https://lore.kernel.org/r/5f91ff4300bb8c7edacabcd5e19ae727aef5896f.1797802756.git.chris%40chrisdown.name
patch subject: [PATCH v3 2/8] liveupdate: expose incoming session state in sysfs
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
docutils: docutils (Docutils 0.23.2, Python 3.13.5, on linux)
sphinx: sphinx-build 9.2.0
reproduce: (https://download.01.org/0day-ci/archive/20261221/20261221121842.6RpCe6Ib-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261221121842.6RpCe6Ib-lkp@intel.com/

All warnings (new ones prefixed by >>):

   WARNING: /sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/touchpad/enabled is defined 2 times: Documentation/ABI/testing/sysfs-driver-hid-lenovo-go:636; Documentation/ABI/testing/sysfs-driver-hid-lenovo-go-s:252
   WARNING: /sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/touchpad/enabled_index is defined 2 times: Documentation/ABI/testing/sysfs-driver-hid-lenovo-go:645; Documentation/ABI/testing/sysfs-driver-hid-lenovo-go-s:261
   Documentation/ABI/testing/sysfs-class-power-rt9467:1: WARNING: Inline emphasis start-string without end-string. [docutils]
   Documentation/ABI/testing/sysfs-class-power-rt9471:1: WARNING: Inline emphasis start-string without end-string. [docutils]
   Documentation/ABI/testing/sysfs-kernel-liveupdate:10: ERROR: Unexpected indentation. [docutils]
>> Documentation/ABI/testing/sysfs-kernel-liveupdate:10: WARNING: Block quote ends without a blank line; unexpected unindent. [docutils]
   Documentation/ABI/testing/sysfs-kernel-liveupdate:10: ERROR: Unexpected indentation. [docutils]
   Documentation/driver-api/basics:42: ./kernel/time/time.c:387: WARNING: Duplicate C declaration, also defined at driver-api/basics:436.
   Declaration is '.. c:function:: unsigned int jiffies_to_msecs (const unsigned long j)'. [duplicate_declaration.c]
   Documentation/driver-api/basics:42: ./kernel/time/time.c:410: WARNING: Duplicate C declaration, also defined at driver-api/basics:453.
   Declaration is '.. c:function:: unsigned int jiffies_to_usecs (const unsigned long j)'. [duplicate_declaration.c]


vim +10 Documentation/ABI/testing/sysfs-kernel-liveupdate

     9	
  > 10	What:		/sys/kernel/liveupdate/incoming/state

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
