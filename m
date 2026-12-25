Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798193612;
	b=1Y8NSgeq+sSaaL0mK4LA8IfkAJ05Wnj7MWO5BB3gV/3s7QX6mchEaW5cwjAg069XBr6F
	 NdvtoIyvcBUzHmxgPMhhB19jTNblPhknV7BFASy9LAgsj4HjSg+UBZbvESrTlYf30wrkR
	 uJ7SUKtehyCZn5iwKaxLfOtAyTJqWExQQbCy7VQ1bTMKnriN9huyIb8ygnlRsUi3eU+0D
	 8uggDwWLpb207bGiAQlDFXZZ8bxnbDwIVKccD7QMILQ1vmV9b2PxGmm59LYrfrul0ulty
	 qBqe+SrchBRsN68wTH/agHILNx7cnUcixIYzkd7BtzOaK8447VYaL4R5HHWFNCDIJOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798193612;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-ZohoMailClient;
	bh=hciFo7qsxy7C6G4cimxHZ5KxXLT2vTCtDQ9mg50zFvg=;
	b=kc8nA/KP/Zq39aZ1o7g988SwxpytOCWwUpb2R+NTnloacqDZnpb2982/sKZGaq46pwmh
	 NFWh1zJxGK6SIKhK4YSeu4F+XHU5IhjxyLRCe0U7Rz4+/qbymCATsjwXZC3mC6/aUtsoh
	 5oy9DxyBdCelNH/SMFMCgojZo+DN9WJhGYm5DXTK04+qDKOqAJyfSlzBLFmkS0T02Jc4G
	 fuatJe4haNNx99fhst2DA+QodTIRZ+5ABshc0IF3CobzD/6oJwTEE9hU1n7Wfvltx1+EH
	 OC4W8VXZuaHMh4HXw4H6xvdw8avAkN3iEfxyPXFFRzBE/WzCaBSyDu5DfXNkVOdUHbw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=laveeshbansal.com;
	spf=pass smtp.mailfrom=laveeshbansal.com;
	dkim=pass header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=e+3adTds;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com [165.173.182.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 917DD606A31A;
	Fri, 25 Dec 2026 10:13:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 917DD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=e+3adTds
ARC-Seal: i=1; a=rsa-sha256; t=1798193605; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=K5Czwt2pPv21qoWi/m+iNNfrW/fodeb4JKYDDC0Bs/McCToPjNTXv91W0OnSSYa6UsQpNeMQWVRtJN71RVzgnFF7rxYBRPUquuVadObHVH14YrKS3ZltXjmDjFZUFDR9rbD7e6H+sR5FQcUtjLGB1yxmWX+rWorw1lkSnRcOuLo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798193605; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=hciFo7qsxy7C6G4cimxHZ5KxXLT2vTCtDQ9mg50zFvg=; 
	b=USXWB5FQbTN91RRASi2gnPTid2Mt02JG9lhGCvxIwBdcclj9fFPPGGCKAYIblu3i51gxIYr15ToKR8qfzf5St5IyfOFj3efT4k0LodG2AH6CrHTeITjMIOGMDmkPB4tl6DkK7tI2Meq66oGgNP2I8EduXgvjxRO06t9/RA21kxk=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=laveeshbansal.com;
	spf=pass  smtp.mailfrom=laveeshb@laveeshbansal.com;
	dmarc=pass header.from=<laveeshb@laveeshbansal.com>
DKIM-Signature: a=rsa-sha256; b=e+3adTdsjuOWVoKHc/lL6F3D2ytbG54CFw30CVv03pQ+OpiXinNR4qeNzXo+1o6kf5p4cL7XivMOBfyeeGpXFRaXTo22YUOaPQVF3spW+Rr27igQqvFKDdj+G5CI8FWkdqWZWHuf1cCVZyEREnr+osT2BPVscuVAQS2/ig/9F9U=; c=relaxed/relaxed; s=zoho; d=laveeshbansal.com; v=1; bh=hciFo7qsxy7C6G4cimxHZ5KxXLT2vTCtDQ9mg50zFvg=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798193603345962.4206932534971;
	Fri, 25 Dec 2026 02:13:23 -0800 (PST)
From: Laveesh Bansal <laveeshb@laveeshbansal.com>
To: Miklos Szeredi <miklos@szeredi.hu>
Cc: Jeff Layton <jlayton@kernel.org>,
	fuse-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org
Subject: [PATCH 0/2] fuse: unlock OFD locks on last close
Date: Fri, 25 Dec 2026 02:13:16 -0800
Message-ID: <20261225101318.36967-1-laveeshb@laveeshbansal.com>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-ZohoMailClient: External

This patch series fixes the case where an OFD lock stays held on a
FUSE_POSIX_LOCKS server after the file is closed. Patch 1 is the fix
and patch 2 adds a selftest.

This issue was reported here:
https://github.com/seaweedfs/seaweedfs/issues/12116
They worked around it but I think the kernel should fix it.

I used an LLM to help with the patches and tests.

Laveesh Bansal (2):
  fuse: unlock OFD locks on last close
  selftests/fuse: test unlocking of OFD locks on close

 fs/fuse/file.c                                | 102 +++++++++-
 fs/fuse/fuse_i.h                              |   3 +
 .../selftests/filesystems/fuse/.gitignore     |   1 +
 .../selftests/filesystems/fuse/Makefile       |   2 +
 .../filesystems/fuse/fuse_ofd_lock_test.c     | 188 ++++++++++++++++++
 5 files changed, 290 insertions(+), 6 deletions(-)
 create mode 100644 tools/testing/selftests/filesystems/fuse/fuse_ofd_lock_test.c


base-commit: 485cabb01826ac645a668ca4b652a527142bd063
-- 
2.43.0

