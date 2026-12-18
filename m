Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624820;
	b=vQdZy7Aima/m3b2Tp30omYDcbB2y9YWFAo6ds/bt49aBqtodN1KJGrm53oFgP1w4wVDC
	 doOX1VzL+ZJMxgBpc9kgLlnqxHLoeQR/oXuyF60GQvwQWi/BLBMRbQzSnNwGymyiNFsP/
	 cyvdqkB5QiDg5iReqwCH3ny4UkJUJtfOB3HQC5yc4TGGHwVldHwbks7VqKljqtIPdmZrb
	 zkBPUKJJOockJ53BBVMhKaIktoNKsVKpCp+dfEttjvXxdTuPNVhpBTYrGiw3u9sTklUrG
	 arkJOtDIsC44ddWbo7cJAHmVHhJq4Yk0COi4FBEmVSIlbw0fLcOvRBraLhFECTthzmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624820;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Message-ID:Date:MIME-Version:User-Agent:Content-Language:
	 To:Cc:From:Subject;
	bh=qNtkQj9j4nwv7b5smNC+XyEd3fzXRZbs/hdGH3XEJvQ=;
	b=vzMd6nvfNxNMzetQgJN/TnXMmWw+4raEj46VqYyVgwyMFQLOMr50Y6ErhSONJOHo+3Hq
	 Zaz0s72c/bu1JjoLLEDCOm1bGxwKE+wLslfl+U1lhwLJElCYcnkJSA5x0WMaRTDHI4+8P
	 8WfpygYcvIw15HyUWJhGdOkq9uZYP/mxfBvKhXeDqkPrTPq3P6xcNSwqarA2/lf2q4Jzm
	 KN6gHaDoJGN6Cb6JwWsW6ex7e8SoR/TJn+ETRO5gLEGo4z2q3BNvcKGGwhMBaqeK7Z/bg
	 BHfMNG+uZUcfDHIVRe+Er0OF9lzyo8108s8Keb/qp81j5p9vAhVN8WbypqpePJ3E9iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=iXYyMusz;
	arc=none smtp.remote-ip=209.85.160.43
Received: from mail-oa1-f43.google.com (mail-oa1-f43.google.com [209.85.160.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6154C606A32D
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 20:13:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6154C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=iXYyMusz
Received: by mail-oa1-f43.google.com with SMTP id 586e51a60fabf-4adf4431ca0so641024fac.2
        for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 12:13:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797624818; x=1798229618; darn=vger.kernel.org;
        h=subject:from:cc:to:content-language:user-agent:mime-version:date
         :message-id:content-type:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qNtkQj9j4nwv7b5smNC+XyEd3fzXRZbs/hdGH3XEJvQ=;
        b=iXYyMuszdlFLD8tOugapPqE0xrbBXr3qOMp6g5Qh/9BN2sPI2/7D18V6NXSzaYm9bp
         H59T3EuplBX03RqyUJAT/E7hui9j37QqISMWpHlbJGCll8d59t7uME0CFermDoFuoS2c
         DJfq46Eo07v12lWfATWvrH4+cvqlPig8MG6a8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797624818; x=1798229618;
        h=subject:from:cc:to:content-language:user-agent:mime-version:date
         :message-id:content-type:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qNtkQj9j4nwv7b5smNC+XyEd3fzXRZbs/hdGH3XEJvQ=;
        b=hRNOA20fDtfL78QntxRegCFwuJxrOszbI2bYmoDbUcsvYCh7Ko1jRtSF73F36V93lM
         ydzJXV9VM2VeEMZQxtmGSr5QPzhqe8SlzUi/2+gnRqsyMvi0yJLpgX+6HFmYgvkB16SI
         kq9COzjJ08K3270bkBEAA9ruwry+5vrh3xIfvko1AQy5u/cwl1Rls3oy362wqzF1GmMI
         incle2IKqDF4MRYGqsewpa/YU1bOm2wLyyZwr9t0WXbhdepzlNw/J5ARmEYz4e5AGo+n
         DyyopimyfysGoaGaWD3CeaiPwTvBNx+bjWls1xOZFHR0F8mhLifi3659HjW6inMXSiZw
         RyGA==
X-Forwarded-Encrypted: i=1; AL+hErHv0XgtqLv5oG68Wb0sOp85XOO5jFCVdxI5MMVZ82z7KaSqhezSnt4rzjL4EiJT09FjcfkcLOAuaRhgAouFo1o=@vger.kernel.org
X-Gm-Message-State: AB4q+uHs9s3vaRHSHgAILkVp+yxMbAB2TAua4Se7oFOL17iY1nPlZDLN
	p6urkMCSBddiD9PpCulJlf/WZ+/iE7AH1kBgOCXdALc44R+PlCCZCnRx2K0e23JRdNQ=
X-Gm-Gg: AZFdTZfNRKfDyn50roAK7zR0EkcNuVRgCm4DSg9wK4PhM+uCCTQVTO4xOY5kWoO2AG6
	vj0+ndPtL2zcURCkPYwnf+KTzFJv3S7hHX4XA1rLpR6NMc8Qmh43sWCOZFDMYURTl6vTPquy8IB
	o5+wqjiwCXsHvQS8/GJXyeoVsE4zjdrM45+JFh0HAiJNlMVw3KRjouqBSHfjJDZCTcUUnwhgFHR
	1IBy+l5syCIh7ww0Tl09hVDGXZgytiw6dlYHe/QQO3c0V5siQgxBsa3Ms94TYIh4Et3KWYzO8fM
	CnPtS4YQYCrbktyr9QTimtja3eO2gUFHedkmsLr9zHfCOF0IYfkvfK2EESoHoahrk6Nm94TB/z/
	6WZos09i/rs4gu/PCcyh0QBaC/5BwuX7M8kuBw1zljtFVXSF51we54VOKMTriC30kyP4csAXhDn
	7eyEqrWHKyRcHLFtQkZKhHTP8vp9c5ClbthbMN8qBAROinWcBUISfnRhyJdlbCi6Bpy7fIvezb7
	I80dRLaqZo2dMHmCKQidggU2wQvHk1tG6o4u7DMyVAzu9fm8/4vAr9MGAnOr847U1QCymWK6vAm
	ZzWvkGzG2zO4dNkCcp863PG6FWkaBMlKhIuuaRhqPitiT2oTkQ8H4Fqu6ukLYtZcm23+6/deDbi
	MjcGE8g==
X-Received: by 2002:a05:6870:82ac:b0:50a:314c:7d74 with SMTP id 586e51a60fabf-50c819d3ff8mr4957935fac.0.1797624817899;
        Fri, 18 Dec 2026 12:13:37 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-51172e146f3sm397280fac.2.2026.12.18.12.13.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 12:13:36 -0800 (PST)
Content-Type: multipart/mixed; boundary="------------dQe5g0705SdMlC5Rpa08GPj3"
Message-ID: <9f46079d-7c06-4583-b01b-116dfb017bc3@linuxfoundation.org>
Date: Fri, 18 Dec 2026 13:13:35 -0700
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
Content-Language: en-US
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Shuah Khan <skhan@linuxfoundation.org>, shuah <shuah@kernel.org>,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
From: Shuah Khan <skhan@linuxfoundation.org>
Subject: [GIT PULL] kselftest next update for Linux 7.5-rc1

This is a multi-part message in MIME format.
--------------dQe5g0705SdMlC5Rpa08GPj3
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Linus,

Please pull the following kselftest next update for Linux 7.5-rc1.

linux_kselftest-next-7.5-rc1

Fixes ftrace and resctrl tests:

- selftests/ftrace: Check for dynamic_events before clearing
- selftests/ftrace: Remove non-existent CONFIG_RESERVE_MEM from config
- selftests/ftrace: Skip the sample module BTF probes without module BTF
- selftests/resctrl: Recognise aarch64 as a vendor for L3_NONCONT_CAT

diff is attached.

thanks,
-- Shuah

----------------------------------------------------------------
The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

   git://git.kernel.org/pub/scm/linux/kernel/git/shuah/linux-kselftest tags/linux_kselftest-next-7.5-rc1

for you to fetch changes up to 1d31c4e963b8e341d86f218b26c75bcd1107b79a:

   selftests/resctrl: Recognise aarch64 as a vendor for L3_NONCONT_CAT (2026-12-10 09:16:10 -0700)

----------------------------------------------------------------
linux_kselftest-next-7.5-rc1

Fixes ftrace and resctrl tests:

- selftests/ftrace: Check for dynamic_events before clearing
- selftests/ftrace: Remove non-existent CONFIG_RESERVE_MEM from config
- selftests/ftrace: Skip the sample module BTF probes without module BTF
- selftests/resctrl: Recognise aarch64 as a vendor for L3_NONCONT_CAT

----------------------------------------------------------------
Jaewon Jung (1):
       selftests/ftrace: Check for dynamic_events before clearing

Masami Hiramatsu (1):
       selftests/ftrace: Remove non-existent CONFIG_RESERVE_MEM from config

Richard Cheng (1):
       selftests/resctrl: Recognise aarch64 as a vendor for L3_NONCONT_CAT

Sasha Levin (1):
       selftests/ftrace: Skip the sample module BTF probes without module BTF

  tools/testing/selftests/ftrace/boottime/README     |  1 -
  tools/testing/selftests/ftrace/config              |  1 -
  .../ftrace/test.d/dynevent/btf_probe_event.tc      |  3 +++
  .../test.d/dynevent/btf_typecast_accepted.tc       | 22 ++++++++++++++++------
  tools/testing/selftests/ftrace/test.d/functions    |  2 ++
  tools/testing/selftests/resctrl/cat_test.c         |  9 +++++++--
  tools/testing/selftests/resctrl/resctrl.h          |  1 +
  tools/testing/selftests/resctrl/resctrl_tests.c    | 21 +++++++++++++++++++++
  8 files changed, 50 insertions(+), 10 deletions(-)
----------------------------------------------------------------
--------------dQe5g0705SdMlC5Rpa08GPj3
Content-Type: text/x-patch; charset=UTF-8;
 name="linux_kselftest-next-7.5-rc1.diff"
Content-Disposition: attachment; filename="linux_kselftest-next-7.5-rc1.diff"
Content-Transfer-Encoding: base64

ZGlmZiAtLWdpdCBhL3Rvb2xzL3Rlc3Rpbmcvc2VsZnRlc3RzL2Z0cmFjZS9ib290dGltZS9S
RUFETUUgYi90b29scy90ZXN0aW5nL3NlbGZ0ZXN0cy9mdHJhY2UvYm9vdHRpbWUvUkVBRE1F
CmluZGV4IDFlYjAxOTFkNzVkNC4uNTM3MTkwN2M3ZjBkIDEwMDY0NAotLS0gYS90b29scy90
ZXN0aW5nL3NlbGZ0ZXN0cy9mdHJhY2UvYm9vdHRpbWUvUkVBRE1FCisrKyBiL3Rvb2xzL3Rl
c3Rpbmcvc2VsZnRlc3RzL2Z0cmFjZS9ib290dGltZS9SRUFETUUKQEAgLTQ1LDcgKzQ1LDYg
QEAgQWRkaXRpb25hbCBmZWF0dXJlLXNwZWNpZmljIGNvbmZpZyBvcHRpb25zIGVuYWJsZSBy
ZXNwZWN0aXZlIHRlc3RjYXNlczoKIC0gYENPTkZJR19FUFJPQkVfRVZFTlRTPXlgIChmb3Ig
ZXByb2JlIHRlc3RzKQogLSBgQ09ORklHX0ZQUk9CRV9FVkVOVFM9eWAgKGZvciBmcHJvYmUg
YW5kIHRyYWNlcG9pbnQgcHJvYmUgdGVzdHMpCiAtIGBDT05GSUdfRlVOQ1RJT05fVFJBQ0VS
PXlgIChmb3IgdHJhY2VyIG9wdGlvbnMpCi0tIGBDT05GSUdfUkVTRVJWRV9NRU09eWAgKGZv
ciBwZXJzaXN0ZW50IHJpbmcgYnVmZmVyIHRlc3RzKQogCiBVc2FnZQogLS0tLS0KZGlmZiAt
LWdpdCBhL3Rvb2xzL3Rlc3Rpbmcvc2VsZnRlc3RzL2Z0cmFjZS9jb25maWcgYi90b29scy90
ZXN0aW5nL3NlbGZ0ZXN0cy9mdHJhY2UvY29uZmlnCmluZGV4IDI5ZjA1ZjdjNmUyYy4uYzQz
ZjI0NzU1YzY0IDEwMDY0NAotLS0gYS90b29scy90ZXN0aW5nL3NlbGZ0ZXN0cy9mdHJhY2Uv
Y29uZmlnCisrKyBiL3Rvb2xzL3Rlc3Rpbmcvc2VsZnRlc3RzL2Z0cmFjZS9jb25maWcKQEAg
LTIyLDcgKzIyLDYgQEAgQ09ORklHX01PRFVMRV9VTkxPQUQ9eQogQ09ORklHX1BSRUVNUFRJ
UlFfREVMQVlfVEVTVD1tCiBDT05GSUdfUFJFRU1QVF9UUkFDRVI9eQogQ09ORklHX1BST0JF
X0VWRU5UU19CVEZfQVJHUz15Ci1DT05GSUdfUkVTRVJWRV9NRU09eQogQ09ORklHX1NBTVBM
RVM9eQogQ09ORklHX1NBTVBMRV9GVFJBQ0VfRElSRUNUPW0KIENPTkZJR19TQU1QTEVfVFJB
Q0VfRVZFTlRTPW0KZGlmZiAtLWdpdCBhL3Rvb2xzL3Rlc3Rpbmcvc2VsZnRlc3RzL2Z0cmFj
ZS90ZXN0LmQvZHluZXZlbnQvYnRmX3Byb2JlX2V2ZW50LnRjIGIvdG9vbHMvdGVzdGluZy9z
ZWxmdGVzdHMvZnRyYWNlL3Rlc3QuZC9keW5ldmVudC9idGZfcHJvYmVfZXZlbnQudGMKaW5k
ZXggYmY3MTM2OGMzMWE0Li5kODMyZWNhMDU4ZGUgMTAwNjQ0Ci0tLSBhL3Rvb2xzL3Rlc3Rp
bmcvc2VsZnRlc3RzL2Z0cmFjZS90ZXN0LmQvZHluZXZlbnQvYnRmX3Byb2JlX2V2ZW50LnRj
CisrKyBiL3Rvb2xzL3Rlc3Rpbmcvc2VsZnRlc3RzL2Z0cmFjZS90ZXN0LmQvZHluZXZlbnQv
YnRmX3Byb2JlX2V2ZW50LnRjCkBAIC04LDYgKzgsOSBAQCBpZiAhIGxzbW9kIHwgZ3JlcCAt
cSB0cmFjZV9ldmVudHNfc2FtcGxlOyB0aGVuCiAgIG1vZHByb2JlIHRyYWNlLWV2ZW50cy1z
YW1wbGUgfHwgZXhpdF91bnJlc29sdmVkCiBmaQogCisjIFRoZSB0eXBlY2FzdCBiZWxvdyBu
ZWVkcyB0aGUgQlRGIG9mIHRoZSBtb2R1bGUKK1sgLWUgL3N5cy9rZXJuZWwvYnRmL3RyYWNl
X2V2ZW50c19zYW1wbGUgXSB8fCBleGl0X3Vuc3VwcG9ydGVkCisKIGVjaG8gMCA+IGV2ZW50
cy9lbmFibGUKIGVjaG8gPiBkeW5hbWljX2V2ZW50cwogCmRpZmYgLS1naXQgYS90b29scy90
ZXN0aW5nL3NlbGZ0ZXN0cy9mdHJhY2UvdGVzdC5kL2R5bmV2ZW50L2J0Zl90eXBlY2FzdF9h
Y2NlcHRlZC50YyBiL3Rvb2xzL3Rlc3Rpbmcvc2VsZnRlc3RzL2Z0cmFjZS90ZXN0LmQvZHlu
ZXZlbnQvYnRmX3R5cGVjYXN0X2FjY2VwdGVkLnRjCmluZGV4IGRkNTU1MjcyNzA1NC4uNTBk
MzAzZjdhY2M5IDEwMDY0NAotLS0gYS90b29scy90ZXN0aW5nL3NlbGZ0ZXN0cy9mdHJhY2Uv
dGVzdC5kL2R5bmV2ZW50L2J0Zl90eXBlY2FzdF9hY2NlcHRlZC50YworKysgYi90b29scy90
ZXN0aW5nL3NlbGZ0ZXN0cy9mdHJhY2UvdGVzdC5kL2R5bmV2ZW50L2J0Zl90eXBlY2FzdF9h
Y2NlcHRlZC50YwpAQCAtMjUsNiArMjUsMTIgQEAgaWYgISBsc21vZCB8IGdyZXAgLXEgdHJh
Y2VfZXZlbnRzX3NhbXBsZTsgdGhlbgogICBtb2Rwcm9iZSB0cmFjZS1ldmVudHMtc2FtcGxl
IHx8IGV4aXRfdW5yZXNvbHZlZAogZmkKIAorIyBUaGUgc2FtcGxlX3RpbWVyX2NiKCkgcHJv
YmVzIG5lZWQgdGhlIEJURiBvZiB0aGUgbW9kdWxlCitTQU1QTEVfQlRGPQoraWYgWyAtZSAv
c3lzL2tlcm5lbC9idGYvdHJhY2VfZXZlbnRzX3NhbXBsZSBdIDsgdGhlbgorICBTQU1QTEVf
QlRGPXllcworZmkKKwogaWYgWyAiJEZQUk9CRVMiIF0gOyB0aGVuCiAgICMgMS4gVGVzdCBi
YXNpYyB0eXBlY2FzdCBvbiBmcHJvYmUKICAgZWNobyAnZjpmcGV2ZW50MSB2ZnNfcmVhZCBu
YW1lPShmaWxlKWZpbGUtPmZfcGF0aC5kZW50cnktPmRfbmFtZS5uYW1lOnN0cmluZycgPj4g
ZHluYW1pY19ldmVudHMKQEAgLTQyLDggKzQ4LDEwIEBAIGlmIFsgIiRGUFJPQkVTIiBdIDsg
dGhlbgogICBlY2hvICdmOmZwZXZlbnQ4IHZmc19yZWFkIHBpZD0odGFza19zdHJ1Y3QsZ3Jv
dXBfbGVhZGVyKSRjdXJyZW50LT5waWQnID4+IGR5bmFtaWNfZXZlbnRzCiAKICAgIyBUZXN0
IHRoaXNfY3B1X3JlYWQgYW5kIHRoaXNfY3B1X3B0ciBvbiBmcHJvYmUKLSAgZWNobyAnZjpm
cGV2ZW50OSBzYW1wbGVfdGltZXJfY2IgbmFtZT0oZm9vX3RpbWVyX2RhdGEsdGltZXIpdC0+
bmFtZTpzdHJpbmcgY291bnQ9dGhpc19jcHVfcmVhZCgoZm9vX3RpbWVyX2RhdGEsdGltZXIp
dC0+Y291bnRlciknID4+IGR5bmFtaWNfZXZlbnRzCi0gIGVjaG8gJ2Y6ZnBldmVudDEwIHNh
bXBsZV90aW1lcl9jYiBwdHI9dGhpc19jcHVfcHRyKChmb29fdGltZXJfZGF0YSx0aW1lcil0
LT5jb3VudGVyKScgPj4gZHluYW1pY19ldmVudHMKKyAgaWYgWyAiJFNBTVBMRV9CVEYiIF0g
OyB0aGVuCisgICAgZWNobyAnZjpmcGV2ZW50OSBzYW1wbGVfdGltZXJfY2IgbmFtZT0oZm9v
X3RpbWVyX2RhdGEsdGltZXIpdC0+bmFtZTpzdHJpbmcgY291bnQ9dGhpc19jcHVfcmVhZCgo
Zm9vX3RpbWVyX2RhdGEsdGltZXIpdC0+Y291bnRlciknID4+IGR5bmFtaWNfZXZlbnRzCisg
ICAgZWNobyAnZjpmcGV2ZW50MTAgc2FtcGxlX3RpbWVyX2NiIHB0cj10aGlzX2NwdV9wdHIo
KGZvb190aW1lcl9kYXRhLHRpbWVyKXQtPmNvdW50ZXIpJyA+PiBkeW5hbWljX2V2ZW50cwor
ICBmaQogZmkKIAogaWYgWyAiJEtQUk9CRVMiIF0gOyB0aGVuCkBAIC02Myw4ICs3MSwxMCBA
QCBpZiBbICIkS1BST0JFUyIgXSA7IHRoZW4KICAgZWNobyAncDprcGV2ZW50OCB2ZnNfcmVh
ZCBwaWQ9KHRhc2tfc3RydWN0LGdyb3VwX2xlYWRlcikkY3VycmVudC0+cGlkJyA+PiBkeW5h
bWljX2V2ZW50cwogCiAgICMgVGVzdCB0aGlzX2NwdV9yZWFkIGFuZCB0aGlzX2NwdV9wdHIg
b24ga3Byb2JlCi0gIGVjaG8gJ3A6a3BldmVudDkgc2FtcGxlX3RpbWVyX2NiIG5hbWU9KGZv
b190aW1lcl9kYXRhLHRpbWVyKXQtPm5hbWU6c3RyaW5nIGNvdW50PXRoaXNfY3B1X3JlYWQo
KGZvb190aW1lcl9kYXRhLHRpbWVyKXQtPmNvdW50ZXIpJyA+PiBkeW5hbWljX2V2ZW50cwot
ICBlY2hvICdwOmtwZXZlbnQxMCBzYW1wbGVfdGltZXJfY2IgcHRyPXRoaXNfY3B1X3B0cigo
Zm9vX3RpbWVyX2RhdGEsdGltZXIpdC0+Y291bnRlciknID4+IGR5bmFtaWNfZXZlbnRzCisg
IGlmIFsgIiRTQU1QTEVfQlRGIiBdIDsgdGhlbgorICAgIGVjaG8gJ3A6a3BldmVudDkgc2Ft
cGxlX3RpbWVyX2NiIG5hbWU9KGZvb190aW1lcl9kYXRhLHRpbWVyKXQtPm5hbWU6c3RyaW5n
IGNvdW50PXRoaXNfY3B1X3JlYWQoKGZvb190aW1lcl9kYXRhLHRpbWVyKXQtPmNvdW50ZXIp
JyA+PiBkeW5hbWljX2V2ZW50cworICAgIGVjaG8gJ3A6a3BldmVudDEwIHNhbXBsZV90aW1l
cl9jYiBwdHI9dGhpc19jcHVfcHRyKChmb29fdGltZXJfZGF0YSx0aW1lcil0LT5jb3VudGVy
KScgPj4gZHluYW1pY19ldmVudHMKKyAgZmkKIGZpCiAKICMgVmVyaWZ5IHRoZSBldmVudHMg
ZXhpc3QgaW4gZHluYW1pY19ldmVudHMKQEAgLTc3LDcgKzg3LDcgQEAgaWYgWyAiJEZQUk9C
RVMiIF0gOyB0aGVuCiAgIGdyZXAgLXEgImZwZXZlbnQ2ICIgZHluYW1pY19ldmVudHMKICAg
Z3JlcCAtcSAiZnBldmVudDcgIiBkeW5hbWljX2V2ZW50cwogICBncmVwIC1xICJmcGV2ZW50
OCAiIGR5bmFtaWNfZXZlbnRzCi0gIGlmIGxzbW9kIHwgZ3JlcCAtcSB0cmFjZV9ldmVudHNf
c2FtcGxlOyB0aGVuCisgIGlmIFsgIiRTQU1QTEVfQlRGIiBdIDsgdGhlbgogICAgIGdyZXAg
LXEgImZwZXZlbnQ5ICIgZHluYW1pY19ldmVudHMKICAgICBncmVwIC1xICJmcGV2ZW50MTAg
IiBkeW5hbWljX2V2ZW50cwogICBmaQpAQCAtOTIsNyArMTAyLDcgQEAgaWYgWyAiJEtQUk9C
RVMiIF0gOyB0aGVuCiAgIGdyZXAgLXEgImtwZXZlbnQ2ICIgZHluYW1pY19ldmVudHMKICAg
Z3JlcCAtcSAia3BldmVudDcgIiBkeW5hbWljX2V2ZW50cwogICBncmVwIC1xICJrcGV2ZW50
OCAiIGR5bmFtaWNfZXZlbnRzCi0gIGlmIGxzbW9kIHwgZ3JlcCAtcSB0cmFjZV9ldmVudHNf
c2FtcGxlOyB0aGVuCisgIGlmIFsgIiRTQU1QTEVfQlRGIiBdIDsgdGhlbgogICAgIGdyZXAg
LXEgImtwZXZlbnQ5ICIgZHluYW1pY19ldmVudHMKICAgICBncmVwIC1xICJrcGV2ZW50MTAg
IiBkeW5hbWljX2V2ZW50cwogICBmaQpkaWZmIC0tZ2l0IGEvdG9vbHMvdGVzdGluZy9zZWxm
dGVzdHMvZnRyYWNlL3Rlc3QuZC9mdW5jdGlvbnMgYi90b29scy90ZXN0aW5nL3NlbGZ0ZXN0
cy9mdHJhY2UvdGVzdC5kL2Z1bmN0aW9ucwppbmRleCA4MjYxNDFlMjk5ZTUuLjRmMmFiYjA1
ZTM2NSAxMDA2NDQKLS0tIGEvdG9vbHMvdGVzdGluZy9zZWxmdGVzdHMvZnRyYWNlL3Rlc3Qu
ZC9mdW5jdGlvbnMKKysrIGIvdG9vbHMvdGVzdGluZy9zZWxmdGVzdHMvZnRyYWNlL3Rlc3Qu
ZC9mdW5jdGlvbnMKQEAgLTg0LDYgKzg0LDggQEAgY2xlYXJfc3ludGhldGljX2V2ZW50cygp
IHsgIyByZXNldCBhbGwgY3VycmVudCBzeW50aGV0aWMgZXZlbnRzCiB9CiAKIGNsZWFyX2R5
bmFtaWNfZXZlbnRzKCkgeyAjIHJlc2V0IGFsbCBjdXJyZW50IGR5bmFtaWMgZXZlbnRzCisg
ICAgWyAtZiBkeW5hbWljX2V2ZW50cyBdIHx8IHJldHVybiAwCisKICAgICBhZ2Fpbj0xCiAg
ICAgc3RvcD0xCiAgICAgIyBsb29wIG11bGl0cGxlIHRpbWVzIGFzIHNvbWUgZXZlbnRzIHJl
cXVpcmUgb3RoZXIgdG8gYmUgcmVtb3ZlZCBmaXJzdApkaWZmIC0tZ2l0IGEvdG9vbHMvdGVz
dGluZy9zZWxmdGVzdHMvcmVzY3RybC9jYXRfdGVzdC5jIGIvdG9vbHMvdGVzdGluZy9zZWxm
dGVzdHMvcmVzY3RybC9jYXRfdGVzdC5jCmluZGV4IDBhNDE3MjY3ZGQ3NC4uNzUwMWVjZWY1
MmY5IDEwMDY0NAotLS0gYS90b29scy90ZXN0aW5nL3NlbGZ0ZXN0cy9yZXNjdHJsL2NhdF90
ZXN0LmMKKysrIGIvdG9vbHMvdGVzdGluZy9zZWxmdGVzdHMvcmVzY3RybC9jYXRfdGVzdC5j
CkBAIC0yNzEsOCArMjcxLDEzIEBAIHN0YXRpYyBib29sIGFyY2hfc3VwcG9ydHNfbm9uY29u
dF9jYXQoY29uc3Qgc3RydWN0IHJlc2N0cmxfdGVzdCAqdGVzdCkKIHsKIAl1bnNpZ25lZCBp
bnQgdmVuZG9yX2lkID0gZ2V0X3ZlbmRvcigpOwogCi0JLyogQU1EIGFuZCBIeWdvbiBhbHdh
eXMgc3VwcG9ydCBub24tY29udGlndW91cyBDQk0uICovCi0JaWYgKHZlbmRvcl9pZCA9PSBB
UkNIX0FNRCB8fCB2ZW5kb3JfaWQgPT0gQVJDSF9IWUdPTikKKwkvKgorCSAqIEFNRCBhbmQg
SHlnb24gYWx3YXlzIHN1cHBvcnQgbm9uLWNvbnRpZ3VvdXMgQ0JNLiBBUk0vTVBBTSBkZWZp
bmVzCisJICogTVBBTUNGR19DUEJNIGFzIGEgYml0bWFwIHdpdGggbm8gY29udGlndWl0eSBj
b25zdHJhaW50IHBlciBBUk0KKwkgKiBJSEkwMDk5LgorCSAqLworCWlmICh2ZW5kb3JfaWQg
PT0gQVJDSF9BTUQgfHwgdmVuZG9yX2lkID09IEFSQ0hfSFlHT04gfHwKKwkgICAgdmVuZG9y
X2lkID09IEFSQ0hfQVJNKQogCQlyZXR1cm4gdHJ1ZTsKIAogI2lmIGRlZmluZWQoX19pMzg2
X18pIHx8IGRlZmluZWQoX194ODZfNjRfXykgLyogYXJjaCAqLwpkaWZmIC0tZ2l0IGEvdG9v
bHMvdGVzdGluZy9zZWxmdGVzdHMvcmVzY3RybC9yZXNjdHJsLmggYi90b29scy90ZXN0aW5n
L3NlbGZ0ZXN0cy9yZXNjdHJsL3Jlc2N0cmwuaAppbmRleCBhNzU1NmNkYWUwZGUuLjAzYjQ1
MDBjMWY3ZiAxMDA2NDQKLS0tIGEvdG9vbHMvdGVzdGluZy9zZWxmdGVzdHMvcmVzY3RybC9y
ZXNjdHJsLmgKKysrIGIvdG9vbHMvdGVzdGluZy9zZWxmdGVzdHMvcmVzY3RybC9yZXNjdHJs
LmgKQEAgLTQxLDYgKzQxLDcgQEAKICNkZWZpbmUgQVJDSF9JTlRFTAlCSVQoMCkKICNkZWZp
bmUgQVJDSF9BTUQJQklUKDEpCiAjZGVmaW5lIEFSQ0hfSFlHT04JQklUKDIpCisjZGVmaW5l
IEFSQ0hfQVJNCUJJVCgzKQogCiAjZGVmaW5lIEVORF9PRl9URVNUUwkxCiAKZGlmZiAtLWdp
dCBhL3Rvb2xzL3Rlc3Rpbmcvc2VsZnRlc3RzL3Jlc2N0cmwvcmVzY3RybF90ZXN0cy5jIGIv
dG9vbHMvdGVzdGluZy9zZWxmdGVzdHMvcmVzY3RybC9yZXNjdHJsX3Rlc3RzLmMKaW5kZXgg
ZGJjZDVlZWE5ZmJjLi4wMjg5NGVhNzliYmEgMTAwNjQ0Ci0tLSBhL3Rvb2xzL3Rlc3Rpbmcv
c2VsZnRlc3RzL3Jlc2N0cmwvcmVzY3RybF90ZXN0cy5jCisrKyBiL3Rvb2xzL3Rlc3Rpbmcv
c2VsZnRlc3RzL3Jlc2N0cmwvcmVzY3RybF90ZXN0cy5jCkBAIC0yMyw2ICsyMywxNSBAQCBz
dGF0aWMgc3RydWN0IHJlc2N0cmxfdGVzdCAqcmVzY3RybF90ZXN0c1tdID0gewogCSZsMl9u
b25jb250X2NhdF90ZXN0LAogfTsKIAorc3RhdGljIGJvb2wgZGV0ZWN0X2FhcmNoNjQodm9p
ZCkKK3sKKyNpZiBkZWZpbmVkKF9fYWFyY2g2NF9fKQorCXJldHVybiB0cnVlOworI2Vsc2UK
KwlyZXR1cm4gZmFsc2U7CisjZW5kaWYKK30KKwogc3RhdGljIHVuc2lnbmVkIGludCBkZXRl
Y3RfdmVuZG9yKHZvaWQpCiB7CiAJc3RhdGljIHVuc2lnbmVkIGludCB2ZW5kb3JfaWQ7CkBA
IC0zNCw2ICs0MywxOCBAQCBzdGF0aWMgdW5zaWduZWQgaW50IGRldGVjdF92ZW5kb3Iodm9p
ZCkKIAlpZiAoaW5pdGlhbGl6ZWQpCiAJCXJldHVybiB2ZW5kb3JfaWQ7CiAKKwlpZiAoZGV0
ZWN0X2FhcmNoNjQoKSkgeworCQkvKgorCQkgKiBhYXJjaDY0IGhhcyBubyB1c2Vyc3BhY2Ug
dmVuZG9yX2lkIGluIC9wcm9jL2NwdWluZm8uCisJCSAqIE1QQU0tY2FwYWJsZSBBUk0gaW1w
bGVtZW50YXRpb25zIGZvbGxvdyBBUk0gSUhJMDA5OTsKKwkJICogdHJlYXQgYWxsIGFhcmNo
NjQgYnVpbGRzIGFzIGEgc2luZ2xlIHZlbmRvciBmb3IgdGhlCisJCSAqIHB1cnBvc2VzIG9m
IHJlc2N0cmwgc2VsZnRlc3RzLgorCQkgKi8KKwkJdmVuZG9yX2lkID0gQVJDSF9BUk07CisJ
CWluaXRpYWxpemVkID0gdHJ1ZTsKKwkJcmV0dXJuIHZlbmRvcl9pZDsKKwl9CisKIAlpbmYg
PSBmb3BlbigiL3Byb2MvY3B1aW5mbyIsICJyIik7CiAJaWYgKCFpbmYpIHsKIAkJdmVuZG9y
X2lkID0gMDsK

--------------dQe5g0705SdMlC5Rpa08GPj3--
