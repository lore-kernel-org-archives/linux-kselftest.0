Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873733;
	b=yw0/e5YhzX/cKT/tIGh0VDUzxICSnsDIkyE/hiLW/FqtpoWwPBkGNV3TFRjMMLhb0WnV
	 gBhvI9PPadr294U+a4T0l3R5xWXsQQ9GctEixZ6Ph5WezL7LjgIP2Uo/C+QzfHJzd/2Hn
	 12rgTvoRvWJgT9DJbSMOxFfXnLmhXE2+gRH4s0QfgDIg8mmGs7pmxg8dGgZ9+VJ3q5ueP
	 d//s64Jq5F3rFjg+Id3s20LUV6ibsDZuZQKz8QdRoG6sStWbqxUAFHCRKGXM7bTvm3Zhd
	 4tLOumFFjwf2f53ihoWzTXJrBTmXTyECi1ITaAsGvKDre7BJzkGsKmCxMlCmGWMDkwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873733;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=nFJzOB5jajKEjp2iDxEY9mGbo2m0gPtV8Rz20MThK7U=;
	b=AV8wQT4hM5Y/kfKWGZnO7GVmFZpM7zQe2RiOmS62KWWi5GGOE3elZqKL6kfBEdRr0dPE
	 cJUSd3e6yFXIzin+QL4RhaYf3oqV1kveGDhM69X2dMqc64iSdKi7bhtTW19x7wL/Obuld
	 090vAJL4SiqHDxaB80fQcQRr+uqA0RMl+6UnPAEjTlzyDLdJbkLzLzDINvFglCqoDhyOf
	 x2si93bRc7WgW/8D7LSFJx9WpV/kQlRJU/5a6RHwHjT+udVMx+CvT0MQNtBEQV/8x+xyr
	 +c7KzZgsCiUD+FL2wszQ8N9PA2Ey9DVd7PalAm6IIMDGyZD2y6lWPHBpKL1ufcwz2sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ij7VweVm;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BF1360AE6FB;
	Mon, 21 Dec 2026 17:22:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BF1360AE6FB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ij7VweVm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797873733; x=1829409733;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=nFJzOB5jajKEjp2iDxEY9mGbo2m0gPtV8Rz20MThK7U=;
  b=Ij7VweVm8m2fMlnZrth5PkyjyCAAfM6ILniwbQYlFpO7TuPm8/iVqpzD
   o9hU/UkJWQHpvHBVs3NETf7Q0k16C8m8nEo7bgh99h+jiZzUlKuNtXF0A
   3oaQkTtMW/UUYDjaATUyFEEyidEWehDwj1lPyh23lUCwGrmm1dBqc2qw9
   Dild1pofLV5iyO4E5N+MkLzdvDqt5m8kqznVVKp5orwiOZ/RMYMXqqsgn
   1p5xgNaQqGrMWV1+Zwj6SPYQJ492F0osGqtZCJ9Avu9Ot1HYeX3TJadyv
   n0xwQKCZznIbozgRcI/ekadLYW7jfxGqkoWAFknhvIIeIs/SX4Dgk83IK
   A==;
X-CSE-ConnectionGUID: A/lEL2vjQ++VXeYrstvoLQ==
X-CSE-MsgGUID: OjZuS+tHRGS0zwD5waWlMA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7033085"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="7033085"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 09:22:13 -0800
X-CSE-ConnectionGUID: O1UuAISNSg6iH+1hcwVfJQ==
X-CSE-MsgGUID: eqU6SiV3QvWHlrdEHdYDFw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="19090300"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 21 Dec 2026 09:22:09 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfh5L-000000000SN-0Pfh;
	Mon, 21 Dec 2026 17:22:07 +0000
Date: Mon, 21 Dec 2026 18:21:49 +0100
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
Subject: Re: [PATCH v3 5/8] kho: expose handover status in sysfs
Message-ID: <20261221181722.OAJ9bHlb-lkp@intel.com>
References: <de00cdeb8932174206b803cdffffc7f0ca536696.1797802756.git.chris@chrisdown.name>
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
In-Reply-To: <de00cdeb8932174206b803cdffffc7f0ca536696.1797802756.git.chris@chrisdown.name>

Hi Chris,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 507b1167dcd868ab7ad0fdb92051a723aa4bb44d]

url:    https://github.com/intel-lab-lkp/linux/commits/Chris-Down/kho-reclaim-the-metadata-page-left-reserved-after-kexec/20261220-134116
base:   507b1167dcd868ab7ad0fdb92051a723aa4bb44d
patch link:    https://lore.kernel.org/r/de00cdeb8932174206b803cdffffc7f0ca536696.1797802756.git.chris%40chrisdown.name
patch subject: [PATCH v3 5/8] kho: expose handover status in sysfs
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
docutils: docutils (Docutils 0.23.2, Python 3.13.5, on linux)
sphinx: sphinx-build 9.2.0
reproduce: (https://download.01.org/0day-ci/archive/20261221/20261221181722.OAJ9bHlb-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261221181722.OAJ9bHlb-lkp@intel.com/

All warnings (new ones prefixed by >>):

   WARNING: /sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/touchpad/enabled is defined 2 times: Documentation/ABI/testing/sysfs-driver-hid-lenovo-go:636; Documentation/ABI/testing/sysfs-driver-hid-lenovo-go-s:252
   WARNING: /sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/touchpad/enabled_index is defined 2 times: Documentation/ABI/testing/sysfs-driver-hid-lenovo-go:645; Documentation/ABI/testing/sysfs-driver-hid-lenovo-go-s:261
   Documentation/ABI/testing/sysfs-class-power-rt9467:1: WARNING: Inline emphasis start-string without end-string. [docutils]
   Documentation/ABI/testing/sysfs-class-power-rt9471:1: WARNING: Inline emphasis start-string without end-string. [docutils]
   Documentation/ABI/testing/sysfs-kernel-kho:1: ERROR: Unexpected indentation. [docutils]
>> Documentation/ABI/testing/sysfs-kernel-kho:1: WARNING: Block quote ends without a blank line; unexpected unindent. [docutils]
   Documentation/ABI/testing/sysfs-kernel-liveupdate:10: ERROR: Unexpected indentation. [docutils]
   Documentation/ABI/testing/sysfs-kernel-liveupdate:10: WARNING: Block quote ends without a blank line; unexpected unindent. [docutils]
   Documentation/ABI/testing/sysfs-kernel-liveupdate:10: ERROR: Unexpected indentation. [docutils]
   Documentation/driver-api/basics:42: ./kernel/time/time.c:387: WARNING: Duplicate C declaration, also defined at driver-api/basics:436.
   Declaration is '.. c:function:: unsigned int jiffies_to_msecs (const unsigned long j)'. [duplicate_declaration.c]


vim +1 Documentation/ABI/testing/sysfs-kernel-kho

   > 1	What:		/sys/kernel/kho/incoming/state

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
