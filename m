Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797888960;
	b=4IkyeoNnc5/HgL59D1fVJP0Lh1p7/556rR4b8a/d+ecs/by0n0gk2RNNzNmW190rPwsW
	 /JSDyS0b+FoS+6/Rx2TM2FKKvjIqu7QZpTe+5xr22Yp+OtfkGWjyHcoPhuUAQOzV+QZOQ
	 Pq3CcC7cywu//wqtduPJmBqKbIXx6VsKwLzTgi7osYKZzoGuYzmATCnfV6DlOECP3PAFJ
	 S/7ZkvXsrpoiBziGcCwq018Pi9NFBOShmNwZDWIazxxbwA6s1ukhbYeu4NKDuAHd8U4pC
	 KdrLCGJ9n/5q5ipgNZSpFWMOPHCano42t87QgTCajOV1tkN7yBJ6/I0+smVLKr5cHaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797888960;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=g2Y8DHYh+cX+IReG5aAWCTLtqFh8SZrnH+0tr69oMiI=;
	b=ebwke1I5FItGryl5kywCwE/h4JKSdCinborahkQhAuTwq/jZMdwtGopk5zld3MN1q+fn
	 S6BHo9fQlM8Fut6F5QnmLSeZz5t4Be8VSTIRvU7/DQTHxqctwYZczOtFqdwXETXyBw+4M
	 t5cX8n4S7i0kxcIDWRvR4n5Yhw9kaQGpjvAHwCedbFgeC8u9mHds6HsEX+5ku/o3/3mgq
	 Qwx32GRhW2Uk4yofJuneshLaeeY8fPNq8KQG8cg9IAQhDtSJywjqWcXoVe+DYAQ3XfyfQ
	 Skq6g1zUNI2gA/K8m4ui2HR55R6PGJ/dkz19b57R+1qLm4CV7Nod/AebMHZmV4l7y1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Izjo4QBC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9C7C60A2604;
	Mon, 21 Dec 2026 21:36:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Izjo4QBC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A2601F00AE8;
	Mon, 21 Dec 2026 21:35:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797888960;
	bh=g2Y8DHYh+cX+IReG5aAWCTLtqFh8SZrnH+0tr69oMiI=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Izjo4QBCKEigBljrzAzKPJSbcZla+3bDYyWSK0N3jMtedpVk7p/2H2y9VFOfTIyEc
	 7INqsxjKR4vEb5AYSBnOFmTHI3wGmhe7RfQuF6UmmdkwhCsqzonw5ePW1u3KxYRJ5l
	 OI/W8zfFbGm7o2Gcr833K3f+lGiG79iZL5BJMCB0jRa4pjcIS7B8jVDYTuIZgIDHME
	 GBgzAOu7jkGXARX4EwJfmuT7TuyDAnhhKspL9/wHS0yCikg/NbI2dmQe/LbRW/MP2T
	 Pu1GjkEI7ktve1km3IwuWnBagLxU9nxHbmgd+vQAw4iDF3HRTwlJoBKsWRBMh+cL2h
	 uwXipH6C37Fuw==
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 8/8] selftests/liveupdate: check handover revival,
 sequence and memory stats
From: Pasha Tatashin <tatashin@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
 Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
 Baoquan He <baoquan.he@linux.dev>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, liveupdate@lists.linux.dev, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, kernel-team@meta.com, 
 Breno Leitao <leitao@debian.org>, sashiko-bot@kernel.org
In-Reply-To: <59433fe8861b6e4d6b07ee557b893258855c3a95.1797802756.git.chris@chrisdown.name>
References: <cover.1797802756.git.chris@chrisdown.name>
 <59433fe8861b6e4d6b07ee557b893258855c3a95.1797802756.git.chris@chrisdown.name>
Date: Mon, 21 Dec 2026 16:35:44 -0500
Message-Id: <179788894485.2551658.12543627613440632665.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=584; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=RJCx+8h74TL30kFoqXg2ruE12z5/ZgZyyeY8VCKzKRY=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrKZu1PpMIWcIobrBozE3UB4uRdu/KMnrW+Gb8b
 wE1bfYU+sOJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCaymbtQAKCRC7dyhM23N6
 3jv6D/4mjeFEX5TxHCLr86D70x8Krwk8TezgN0Gcg5bhuiQBb83+uUUHzb1E7zgVLJtxymM7dFC
 5I/LG4g1GxoHzdzG/JLCV7ThgzVQBtRpwXT2uop2vVJsa45aex7hBdjRzhte6cv8tFN+vrfpWO+
 Ka89PLLMe2Hc9dkm1d+qMXwj0NjFeU65DpIvzhQzTq9yMXa87F8xTgl5o3X5b5YWRUangICjV0u
 O6NyddZ2lGlMyOXGkCcS8cAPw05aXUqMUeSARiicIeubtf8S8Bt6KM/P8hiPyg+A6WMjvGyk1y+
 MDxNPrs5ok0DvxVmEqTPHSwqBoQXYeCY6KKG/mTmGqsvfJ6tC49of1bkI1EDhauSEATrMFGtVj1
 St1ZoiEHlIgCeSy1eggrqoOri6vN3ih3MMe+MjH79AX2qWbGRHvw5hxp5iqGnMjMTrQpS3GuLBO
 U2gCpyHujicB9542aXuZ+Qvy2yQ+XD7gee3NkvD+nwTpbDRdLcFvGRx3hRozATQNeDCyONOI1Ar
 8lHFPBQ8iMrvQzt9quOAlf0m2Pl+9VfRujPVfFK6caqK+pbxwyJ8SsGuRQH0QAIuLUY0yXL1iZD
 vpbIKN5uuenZ38fbHXCokN6oZtGldwl1vB+/Qum1ioHNn+ROOeQoE+YQBzA8YhUaNnCY2vWC44p
 QrU6jKobpit2TWQ==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

On Sun, 20 Dec 2026 13:41:38 -0800, Chris Down <chris@chrisdown.name> wrote:
> Extend the handover stats test to cover the new files. On the first
> boot, kho/incoming/state should be none, liveupdate_num 0, and both KHO
> sizes 0. After the kexec, the handover should be revived and
> liveupdate_num should be 1.
> 
> restored_size should grow by at least a page each time a memfd is
> retrieved or dropped. The memfd in the unclaimed session is retrieved
> last, once everything else is done.
> 
> [...]

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha

